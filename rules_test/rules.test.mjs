// Security rules tests for DudhCard (Firestore emulator).
// Run from this folder: npm test
import { readFileSync } from 'node:fs';
import { test, before, after, beforeEach } from 'node:test';
import {
  initializeTestEnvironment,
  assertSucceeds,
  assertFails,
} from '@firebase/rules-unit-testing';
import {
  doc, getDoc, setDoc, updateDoc, deleteDoc, collection, getDocs, query, where,
  writeBatch, serverTimestamp, Timestamp,
} from 'firebase/firestore';

let env;
const SELLER = 'seller1', BUYER = 'buyer1', STRANGER = 'stranger1';
const LINK = 'link1', CODE = 'ABCD2345';
const inAWeek = () => Timestamp.fromMillis(Date.now() + 7 * 864e5);

before(async () => {
  env = await initializeTestEnvironment({
    projectId: 'demo-dudhcard',
    firestore: { rules: readFileSync('../firestore.rules', 'utf8') },
  });
});
after(async () => env.cleanup());

const db = (uid) => (uid ? env.authenticatedContext(uid) : env.unauthenticatedContext()).firestore();

/** Link + invite + one row, written as the seller would (rules apply). */
async function sellerSetup({ expiresAt = inAWeek(), code = CODE, link = LINK } = {}) {
  const s = db(SELLER);
  await assertSucceeds(setDoc(doc(s, 'links', link), {
    sellerUid: SELLER, buyerUid: null, sellerName: 'Shree Dairy', customerName: 'Suraj', createdAt: serverTimestamp(),
  }));
  await assertSucceeds(setDoc(doc(s, 'invites', code), {
    sellerUid: SELLER, linkId: link, sellerName: 'Shree Dairy', customerName: 'Suraj', startDate: '2026-12-01',
    createdAt: serverTimestamp(), expiresAt, used: false,
  }));
  await assertSucceeds(setDoc(doc(s, 'links', link, 'rows', 'de_1'), { t: 'de', d: { id: '1', amountPaise: 6000 } }));
}

/** Buyer uses an invite: invite marked used + link gets buyer, in one batch. */
function joinBatch(uid, { code = CODE, link = LINK } = {}) {
  const f = db(uid);
  const b = writeBatch(f);
  b.update(doc(f, 'invites', code), { used: true, usedBy: uid, usedAt: serverTimestamp() });
  b.update(doc(f, 'links', link), { buyerUid: uid, buyerInvite: code, joinedAt: serverTimestamp() });
  return b.commit();
}

beforeEach(async () => env.clearFirestore());

// ------------------------------------------------------------------ positive
test('POSITIVE: full flow — invite, join, both read, seller writes', async () => {
  await sellerSetup();
  await assertSucceeds(getDoc(doc(db(BUYER), 'invites', CODE)));
  await assertSucceeds(joinBatch(BUYER));
  await assertSucceeds(getDoc(doc(db(BUYER), 'links', LINK)));
  await assertSucceeds(getDocs(collection(db(BUYER), 'links', LINK, 'rows')));
  await assertSucceeds(getDocs(query(collection(db(BUYER), 'links'), where('buyerUid', '==', BUYER))));
  await assertSucceeds(setDoc(doc(db(SELLER), 'links', LINK, 'rows', 'py_1'), { t: 'py', d: { id: '1' } }));
  await assertSucceeds(deleteDoc(doc(db(SELLER), 'links', LINK, 'rows', 'py_1')));
});

test('POSITIVE: seller can re-invite (buyer lost phone) and a new buyer joins', async () => {
  await sellerSetup();
  await assertSucceeds(joinBatch(BUYER));
  await assertSucceeds(setDoc(doc(db(SELLER), 'invites', 'NEWC0DE1'), {
    sellerUid: SELLER, linkId: LINK, sellerName: 'S', customerName: 'C', startDate: '2026-12-01',
    createdAt: serverTimestamp(), expiresAt: inAWeek(), used: false,
  }));
  await assertSucceeds(joinBatch('buyer2', { code: 'NEWC0DE1' }));
});

test('POSITIVE: own profile read/write', async () => {
  await assertSucceeds(setDoc(doc(db(BUYER), 'users', BUYER), { accountId: 'ABCDEFGH', createdAt: serverTimestamp() }));
  await assertSucceeds(getDoc(doc(db(BUYER), 'users', BUYER)));
});

// ------------------------------------------------------------------ negative
test('NEGATIVE: signed-out users can do nothing', async () => {
  await sellerSetup();
  await assertFails(getDoc(doc(db(null), 'links', LINK)));
  await assertFails(getDoc(doc(db(null), 'invites', CODE)));
  await assertFails(getDocs(collection(db(null), 'links', LINK, 'rows')));
  await assertFails(setDoc(doc(db(null), 'links', 'x'), { sellerUid: 'x', buyerUid: null }));
});

test("NEGATIVE: a stranger cannot read someone's link or records", async () => {
  await sellerSetup();
  await assertSucceeds(joinBatch(BUYER));
  await assertFails(getDoc(doc(db(STRANGER), 'links', LINK)));
  await assertFails(getDocs(collection(db(STRANGER), 'links', LINK, 'rows')));
  await assertFails(getDoc(doc(db(STRANGER), 'links', LINK, 'rows', 'de_1')));
  await assertFails(getDocs(collection(db(STRANGER), 'links')));
  await assertFails(getDocs(query(collection(db(STRANGER), 'links'), where('sellerUid', '==', SELLER))));
});

test("NEGATIVE: buyer cannot change the seller's records", async () => {
  await sellerSetup();
  await assertSucceeds(joinBatch(BUYER));
  await assertFails(setDoc(doc(db(BUYER), 'links', LINK, 'rows', 'de_1'), { t: 'de', d: { id: '1', amountPaise: 0 } }));
  await assertFails(setDoc(doc(db(BUYER), 'links', LINK, 'rows', 'de_new'), { t: 'de', d: {} }));
  await assertFails(deleteDoc(doc(db(BUYER), 'links', LINK, 'rows', 'de_1')));
  await assertFails(updateDoc(doc(db(BUYER), 'links', LINK), { sellerName: 'Hacked' }));
  await assertFails(deleteDoc(doc(db(BUYER), 'links', LINK)));
});

test('NEGATIVE: joining without an invite is refused', async () => {
  await sellerSetup();
  await assertFails(updateDoc(doc(db(STRANGER), 'links', LINK), { buyerUid: STRANGER, buyerInvite: 'NOPE0000' }));
  await assertFails(updateDoc(doc(db(STRANGER), 'links', LINK), { buyerUid: STRANGER }));
});

test('NEGATIVE: an invite works only once', async () => {
  await sellerSetup();
  await assertSucceeds(joinBatch(BUYER));
  await assertFails(joinBatch(STRANGER));
  let link;
  await env.withSecurityRulesDisabled(async (c) => { link = (await getDoc(doc(c.firestore(), 'links', LINK))).data(); });
  if (link.buyerUid !== BUYER) throw new Error('buyer was replaced: ' + link.buyerUid);
});

test('NEGATIVE: an expired invite is refused', async () => {
  await sellerSetup({ expiresAt: Timestamp.fromMillis(Date.now() - 1000) });
  await assertFails(joinBatch(BUYER));
});

test('NEGATIVE: seller cannot use their own invite', async () => {
  await sellerSetup();
  await assertFails(joinBatch(SELLER));
});

test("NEGATIVE: an invite for one link cannot open another", async () => {
  await sellerSetup();
  await sellerSetup({ link: 'link2', code: 'WXYZ6789' });
  await assertFails(joinBatch(BUYER, { code: CODE, link: 'link2' }));
});

test('NEGATIVE: invites cannot be listed or guessed in bulk', async () => {
  await sellerSetup();
  await assertFails(getDocs(collection(db(STRANGER), 'invites')));
  await assertFails(getDocs(query(collection(db(STRANGER), 'invites'), where('used', '==', false))));
});

test('NEGATIVE: invite fields cannot be tampered with', async () => {
  await sellerSetup();
  await assertFails(updateDoc(doc(db(BUYER), 'invites', CODE), { used: true, usedBy: BUYER, expiresAt: inAWeek() }));
  await assertFails(updateDoc(doc(db(BUYER), 'invites', CODE), { used: true, usedBy: STRANGER }));
  await assertFails(updateDoc(doc(db(BUYER), 'invites', CODE), { linkId: 'other' }));
  await assertFails(deleteDoc(doc(db(BUYER), 'invites', CODE)));
});

test('NEGATIVE: seller cannot attach a buyer themselves', async () => {
  await sellerSetup();
  await assertFails(updateDoc(doc(db(SELLER), 'links', LINK), { buyerUid: STRANGER }));
});

test("NEGATIVE: nobody can create links or invites in someone else's name", async () => {
  await sellerSetup();
  await assertFails(setDoc(doc(db(STRANGER), 'links', 'fake'), { sellerUid: SELLER, buyerUid: null }));
  await assertFails(setDoc(doc(db(STRANGER), 'links', 'fake2'), { sellerUid: STRANGER, buyerUid: BUYER }));
  await assertFails(setDoc(doc(db(STRANGER), 'invites', 'EVIL0000'), {
    sellerUid: STRANGER, linkId: LINK, sellerName: 'x', customerName: 'x', startDate: '2026-12-01',
    createdAt: serverTimestamp(), expiresAt: inAWeek(), used: false,
  }));
  await assertFails(setDoc(doc(db(STRANGER), 'links', LINK, 'rows', 'de_x'), { t: 'de', d: {} }));
});

test("NEGATIVE: profiles are private", async () => {
  await assertSucceeds(setDoc(doc(db(BUYER), 'users', BUYER), { accountId: 'ABCDEFGH', createdAt: serverTimestamp() }));
  await assertFails(getDoc(doc(db(STRANGER), 'users', BUYER)));
  await assertFails(setDoc(doc(db(STRANGER), 'users', BUYER), { accountId: 'ZZZZZZZZ' }));
  await assertFails(setDoc(doc(db(BUYER), 'users', BUYER), { accountId: 'ABCDEFGH', isAdmin: true }));
});

test('NEGATIVE: everything else is closed', async () => {
  await assertFails(setDoc(doc(db(BUYER), 'anything', 'x'), { a: 1 }));
  await assertFails(getDoc(doc(db(BUYER), 'admin', 'config')));
});
