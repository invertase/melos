import 'package:collection/collection.dart';

import '../package.dart';
import 'logger.dart';

/// Sorts [packages] in topological order so they can be published without
/// errors.
///
/// Packages with inter-dependencies cannot be topologically sorted and will
/// be sorted by name length. This is a heuristic to better handle cyclic
/// dependencies in federated plugins.
void sortPackagesForPublishing(List<Package> packages) {
  final packageNames = packages.map((package) => package.name).toList();
  final graph = <String, Iterable<String>>{
    for (final package in packages)
      package.name: [
        ...package.dependencies.where(packageNames.contains),
        ...package.devDependencies.where(packageNames.contains),
      ],
  };
  // Reversed so that dependencies come before their dependents.
  final ordered = stronglyConnectedComponents(graph).reversed
      .expand(
        (component) => component.sortedByCompare(
          (package) => package.length,
          (a, b) => b - a,
        ),
      )
      .toList();

  packages.sort((a, b) {
    return ordered.indexOf(a.name).compareTo(ordered.indexOf(b.name));
  });
}

/// Sorts [packages] in layered topological order so on each layer packages
/// are not dependent from each other.
/// Based on Kahn's algorithm.
/// Check against cyclic dependencies should be done separately.
List<List<Package>> sortPackagesForExecution(List<Package> packages) {
  final packageMap = {for (final package in packages) package.name: package};
  final nodes = packages.map((package) => package.name).toList();
  final edges = <String, Iterable<String>>{
    for (final package in packages)
      package.name: [
        ...package.dependencies.where(nodes.contains),
        ...package.devDependencies.where(nodes.contains),
      ],
  };
  final inDegree = {for (final node in nodes) node: 0};

  // Calculate indegree for each node
  for (final node in edges.values.flattened) {
    inDegree[node] = inDegree[node]! + 1;
  }

  // Initial layer are nodes which have inDegree 0, that are never dependencies
  final queue = inDegree.entries
      .where((entry) => entry.value == 0)
      .map((entry) => entry.key)
      .toList();

  final layers = <List<String>>[];
  while (queue.isNotEmpty) {
    // Put everything from queue to new layer
    final currentLayer = queue.toList(growable: false);
    queue.clear();
    layers.add(currentLayer);

    // Iterate through child nodes of each node in current layer
    // And decrease it's inDegree value
    // If it is 0 — add to queue for next layer
    final childNodes = currentLayer.map((node) => edges[node] ?? []).flattened;
    for (final childNode in childNodes) {
      inDegree[childNode] = inDegree[childNode]! - 1;
      if (inDegree[childNode] == 0) {
        queue.add(childNode);
      }
    }
  }

  // Map to packages
  return layers
      .map((layer) => layer.map((node) => packageMap[node]!).toList())
      .toList()
      .reversed
      .toList();
}

/// Filters [packageLayers] to contain only [executablePackages].
/// Empty layers are dropped.
List<List<Package>> whereOnlyExecutablePackages(
  List<List<Package>> packageLayers,
  List<Package> executablePackages,
) {
  final executablePackageNames = executablePackages.map(
    (package) => package.name,
  );
  return packageLayers
      .map(
        (packageLayer) => packageLayer
            .where((package) => executablePackageNames.contains(package.name))
            .toList(growable: false),
      )
      .where((layer) => layer.isNotEmpty)
      .toList(growable: false);
}

/// Returns a list of dependency cycles between [packages], taking into
/// account only workspace dependencies.
///
/// All dependencies between packages in the workspace are considered, including
/// `dev_dependencies` and `dependency_overrides`.
List<List<Package>> findCyclicDependenciesInWorkspace(List<Package> packages) {
  final graph = <Package, Iterable<Package>>{};
  void addToGraph(Package package) {
    if (graph.containsKey(package)) return;
    final dependencies = package.allDependenciesInWorkspace.values;
    graph[package] = dependencies;
    dependencies.forEach(addToGraph);
  }

  packages.forEach(addToGraph);

  return stronglyConnectedComponents(graph)
      .where((component) => component.length > 1)
      .map((component) => _findCycle(component, graph))
      .toList();
}

/// Returns a cycle within the strongly connected [component] of [graph], as
/// the list of nodes on it, starting from the node that closes the cycle.
List<T> _findCycle<T>(Set<T> component, Map<T, Iterable<T>> graph) {
  final path = <T>[];
  final visited = <T>{};

  List<T>? visit(T node) {
    final cycleStart = path.indexOf(node);
    if (cycleStart != -1) return path.sublist(cycleStart);
    if (!visited.add(node)) return null;

    path.add(node);
    for (final next in graph[node]!.where(component.contains)) {
      final cycle = visit(next);
      if (cycle != null) return cycle;
    }
    path.removeLast();
    return null;
  }

  return visit(component.first) ??
      (throw StateError('Expected a cycle to be found.'));
}

void printCyclesInDependencies(List<List<Package>> cycles, Logger logger) {
  logger.stdout('🚨 ${cycles.length} cycles in dependencies found:');
  for (final cycle in cycles) {
    logger.stdout(
      '[ ${cycle.map((package) => package.name).join(' -> ')} ]',
    );
  }
}
