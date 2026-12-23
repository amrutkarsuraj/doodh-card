import '../core/database/database.dart';
import '../core/dates.dart';
import '../core/schedule.dart';

enum Role { customer, supplier }

enum SlotState { pending, delivered, skipped }

class ItemView {
  final MilkItem item;
  final ItemPlan plan;
  const ItemView(this.item, this.plan);
  String get id => item.id;
}

/// Ids of rows copied from a linked seller start with this. Such rows are
/// read-only on the buyer's phone: only the seller changes them.
const mirrorPrefix = 'm.';
bool isMirrorId(String id) => id.startsWith(mirrorPrefix);

class CounterpartyView {
  final Counterparty cp;
  final List<ItemView> items;
  final DeliveryRoute? route;
  const CounterpartyView(this.cp, this.items, this.route);

  String get id => cp.id;
  String get name => cp.name;

  /// A buyer's milkman whose records come from the seller's DudhCard.
  bool get isMirror => isMirrorId(cp.id);

  /// Linked either way (seller's customer who joined, or buyer's mirror).
  bool get isLinked => cp.linkId != null;
  bool isArchivedOn(BizDate d) => cp.archivedFrom != null && cp.archivedFrom!.compareTo(d) <= 0;
  bool get isArchived => isArchivedOn(todayBiz());

  /// Today's representative rate/quantity, for list subtitles.
  ItemView? get primaryItem => items.isEmpty ? null : items.first;
}

class WorkspaceData {
  final Workspace workspace;
  final List<CounterpartyView> counterparties; // sorted: route order, stop order, name
  final List<DeliveryRoute> routes;
  final Map<String, CounterpartyView> byId;
  final Map<String, ItemView> itemById;
  final Map<String, String> itemToCounterparty;

  WorkspaceData(this.workspace, this.counterparties, this.routes)
    : byId = {for (final c in counterparties) c.id: c},
      itemById = {
        for (final c in counterparties)
          for (final i in c.items) i.id: i,
      },
      itemToCounterparty = {
        for (final c in counterparties)
          for (final i in c.items) i.id: c.id,
      };

  Role get role => Role.values.byName(workspace.role);
  List<CounterpartyView> get active => counterparties.where((c) => !c.isArchived).toList();

  /// Active and editable here (not a linked seller's read-only copy).
  List<CounterpartyView> get editable => active.where((c) => !c.isMirror).toList();
  List<CounterpartyView> get archived => counterparties.where((c) => c.isArchived).toList();

  /// Display label that keeps same-name counterparties distinguishable (PRD F02).
  String labelOf(CounterpartyView c) {
    final dupes = counterparties.where((o) => o.name.trim().toLowerCase() == c.name.trim().toLowerCase()).length;
    return dupes > 1 ? '${c.name} #${c.cp.localCode}' : c.name;
  }
}

/// One expected or recorded line for a given date.
class SlotView {
  final CounterpartyView cp;
  final ItemView item;
  final DateTime date;
  final Shift? shift; // null for extra lines
  final int? expectedMl;
  final int? ratePaise; // applicable dated rate
  final DeliveryEntry? entry;

  const SlotView({
    required this.cp,
    required this.item,
    required this.date,
    required this.shift,
    required this.expectedMl,
    required this.ratePaise,
    this.entry,
  });

  bool get isExtra => entry?.kind == 'extra';
  SlotState get state => entry == null
      ? SlotState.pending
      : entry!.status == 'skipped'
      ? SlotState.skipped
      : SlotState.delivered;
  bool get isUnexpectedRecord => expectedMl == null && !isExtra && entry != null;
}

class DayStatusSummary {
  final int expected; // scheduled slots
  final int delivered;
  final int skipped;
  final int extras;
  const DayStatusSummary(this.expected, this.delivered, this.skipped, this.extras);
  int get resolved => delivered + skipped;
  int get pending => (expected - resolved).clamp(0, expected);
}

class StatementLine {
  final BizDate date;
  final String kind; // delivery | extra | skipped | payment | reversal | adjustment
  final String title;
  final Shift? shift;
  final int? volumeMl;
  final int? ratePaise;
  final int amountPaise; // signed effect on balance
  final String? id;
  const StatementLine({
    required this.date,
    required this.kind,
    required this.title,
    this.shift,
    this.volumeMl,
    this.ratePaise,
    required this.amountPaise,
    this.id,
  });
}
