import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../app/l10n_ext.dart';
import '../../core/database/database.dart';
import '../../state/providers.dart';
import '../../widgets/common.dart';

/// Manual route grouping and stop order — no GPS (PRD V09).
class RoutesScreen extends ConsumerWidget {
  const RoutesScreen({super.key});

  Future<String?> _nameDialog(BuildContext context, {String initial = ''}) {
    final c = TextEditingController(text: initial);
    final l = context.l;
    return showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(initial.isEmpty ? l.addRoute : l.renameRoute),
        content: TextField(
          controller: c,
          autofocus: true,
          textCapitalization: TextCapitalization.words,
          decoration: InputDecoration(labelText: l.routeName, hintText: l.routeNameHint),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, c.text.trim()), child: Text(l.save)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final wd = ref.watch(workspaceDataProvider).valueOrNull;
    if (wd == null) return const Scaffold();
    final repo = ref.read(repoProvider);
    final unassigned = wd.active.where((c) => c.cp.routeId == null).length;
    return Scaffold(
      appBar: AppBar(title: Text(l.routes)),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: null,
        onPressed: () async {
          final n = await _nameDialog(context);
          if (n != null && n.isNotEmpty) await repo.addRoute(wd.workspace.id, n);
        },
        icon: const Icon(Icons.add_road),
        label: Text(l.addRoute),
      ),
      body: wd.routes.isEmpty
          ? EmptyState(icon: Icons.alt_route, title: l.noRoutesTitle, message: l.noRoutesMessage)
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
              children: [
                for (final r in wd.routes) ...[
                  Card(
                    child: ListTile(
                      leading: const CircleAvatar(child: Icon(Icons.alt_route)),
                      title: Text(r.name, style: Theme.of(context).textTheme.titleMedium),
                      subtitle: Text(l.stopsCount(wd.active.where((c) => c.cp.routeId == r.id).length)),
                      trailing: PopupMenuButton<String>(
                        onSelected: (v) async {
                          if (v == 'rename') {
                            final n = await _nameDialog(context, initial: r.name);
                            if (n != null && n.isNotEmpty) await repo.renameRoute(r.id, n);
                          } else if (v == 'delete' && context.mounted) {
                            final ok = await confirmDialog(
                              context,
                              title: l.deleteRouteTitle(r.name),
                              message: l.deleteRouteMessage,
                              confirm: l.delete,
                              destructive: true,
                            );
                            if (ok) await repo.archiveRoute(r.id);
                          }
                        },
                        itemBuilder: (_) => [
                          PopupMenuItem(value: 'rename', child: Text(l.renameRoute)),
                          PopupMenuItem(value: 'delete', child: Text(l.delete)),
                        ],
                      ),
                      onTap: () =>
                          Navigator.push(context, MaterialPageRoute(builder: (_) => RouteStopsScreen(route: r))),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                if (unassigned > 0)
                  Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(l.unassignedCount(unassigned), style: Theme.of(context).textTheme.bodyLarge),
                  ),
              ],
            ),
    );
  }
}

class RouteStopsScreen extends ConsumerWidget {
  final DeliveryRoute route;
  const RouteStopsScreen({super.key, required this.route});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l = context.l;
    final wd = ref.watch(workspaceDataProvider).valueOrNull;
    if (wd == null) return const Scaffold();
    final repo = ref.read(repoProvider);
    final stops = wd.active.where((c) => c.cp.routeId == route.id).toList();
    final others = wd.active.where((c) => c.cp.routeId != route.id).toList();

    return Scaffold(
      appBar: AppBar(title: Text(route.name)),
      floatingActionButton: others.isEmpty
          ? null
          : FloatingActionButton.extended(
              heroTag: null,
              onPressed: () async {
                final picked = await showDialog<Set<String>>(
                  context: context,
                  builder: (_) =>
                      _PickCustomers(options: others.map((c) => (c.id, wd.labelOf(c), c.route?.name)).toList()),
                );
                if (picked != null && picked.isNotEmpty) await repo.assignRoute(picked.toList(), route.id);
              },
              icon: const Icon(Icons.person_add_alt),
              label: Text(l.addCustomersToRoute),
            ),
      body: stops.isEmpty
          ? EmptyState(icon: Icons.groups_outlined, title: l.noStopsInRoute)
          : Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                  child: Text(l.dragToReorder, style: Theme.of(context).textTheme.bodyMedium),
                ),
                Expanded(
                  child: ReorderableListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                    itemCount: stops.length,
                    onReorder: (from, to) async {
                      final ids = stops.map((c) => c.id).toList();
                      if (to > from) to--;
                      final id = ids.removeAt(from);
                      ids.insert(to, id);
                      await repo.reorderStops(ids);
                    },
                    itemBuilder: (_, i) {
                      final c = stops[i];
                      return Card(
                        key: ValueKey(c.id),
                        margin: const EdgeInsets.only(bottom: 8),
                        child: ListTile(
                          leading: CircleAvatar(child: Text('${i + 1}')),
                          title: Text(wd.labelOf(c)),
                          subtitle: c.cp.address == null ? null : Text(c.cp.address!),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                tooltip: l.removeFromRoute,
                                icon: const Icon(Icons.remove_circle_outline),
                                onPressed: () => repo.assignRoute([c.id], null),
                              ),
                              const Icon(Icons.drag_handle),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
    );
  }
}

class _PickCustomers extends StatefulWidget {
  final List<(String, String, String?)> options;
  const _PickCustomers({required this.options});
  @override
  State<_PickCustomers> createState() => _PickCustomersState();
}

class _PickCustomersState extends State<_PickCustomers> {
  final selected = <String>{};
  @override
  Widget build(BuildContext context) {
    final l = context.l;
    return AlertDialog(
      title: Text(l.addCustomersToRoute),
      content: SizedBox(
        width: double.maxFinite,
        child: ListView(
          shrinkWrap: true,
          children: [
            for (final (id, name, route) in widget.options)
              CheckboxListTile(
                value: selected.contains(id),
                title: Text(name),
                subtitle: route == null ? null : Text(route),
                onChanged: (v) => setState(() => v == true ? selected.add(id) : selected.remove(id)),
              ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: Text(l.cancel)),
        FilledButton(onPressed: () => Navigator.pop(context, selected), child: Text(l.add)),
      ],
    );
  }
}
