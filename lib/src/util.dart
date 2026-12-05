import 'dart:async';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:orgro/l10n/app_localizations.dart';

extension IterUtils<T> on Iterable<T> {
  Iterable<R> zipMap<R, U>(Iterable<U> b, R Function(T, U) visit) sync* {
    final iterA = iterator;
    final iterB = b.iterator;
    while (iterA.moveNext() && iterB.moveNext()) {
      yield visit(iterA.current, iterB.current);
    }
  }

  Iterable<T> unique({Set<T>? cache}) sync* {
    final seen = cache ?? <T>{};
    for (final item in this) {
      if (seen.contains(item)) {
        // skip
      } else {
        seen.add(item);
        yield item;
      }
    }
  }
}

extension IterIterUtils<T> on Iterable<Iterable<T>> {
  Iterable<T> mergeSorted(Comparator<T> compare) sync* {
    final iters = map((source) => source.iterator)
        .where((iter) => iter.moveNext())
        .toList();

    while (iters.isNotEmpty) {
      final iter = iters.reduce(
        (a, b) => compare(a.current, b.current) <= 0 ? a : b,
      );
      yield iter.current;

      if (!iter.moveNext()) {
        iters.remove(iter);
      }
    }
  }
}

extension ListUtils<T> on List<T> {
  bool equals(List<T> other, {bool Function(T?, T?)? valueEquals}) {
    valueEquals ??= (a, b) => a == b;
    if (identical(this, other)) return true;
    if (length != other.length) return false;
    for (var i = 0; i < length; i++) {
      if (!valueEquals(this[i], other[i])) {
        return false;
      }
    }
    return true;
  }
}

extension Iter2Utils<T, U> on Iterable<(T, U)> {
  Iterable<V> map2<V>(V Function(T, U) visit) sync* {
    for (final (a, b) in this) {
      yield visit(a, b);
    }
  }

  bool any2(bool Function(T, U) test) {
    for (final (a, b) in this) {
      if (test(a, b)) return true;
    }
    return false;
  }
}

extension MapUtils<T, U> on Map<T, U> {
  bool unorderedEquals(Map<T, U> other, {bool Function(U?, U?)? valueEquals}) {
    valueEquals ??= (a, b) => a == b;
    if (identical(this, other)) return true;
    if (length != other.length) return false;
    for (final key in keys) {
      if (!other.containsKey(key) || !valueEquals(this[key], other[key])) {
        return false;
      }
    }
    return true;
  }
}

extension ChildrenIterUtils on Iterable<Widget> {
  Iterable<Widget> separatedBy(Widget separator) sync* {
    final iter = iterator;
    if (!iter.moveNext()) return;
    yield iter.current;
    while (iter.moveNext()) {
      yield separator;
      yield iter.current;
    }
  }
}

TextBox renderedBounds(
  BuildContext context,
  BoxConstraints constraints,
  Text text,
) {
  final widget = text.build(context) as RichText;
  final renderObject = widget.createRenderObject(context);
  renderObject.layout(constraints);
  return renderObject
      .getBoxesForSelection(
        TextSelection(
          baseOffset: 0,
          extentOffset: widget.text.toPlainText().length,
        ),
      )
      .first;
}

final platformShortcutKey = Platform.isIOS || Platform.isMacOS
    ? LogicalKeyboardKey.meta
    : LogicalKeyboardKey.control;

extension GlobalPaintBounds on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;

  Rect? get globalPaintBounds {
    if (!mounted) return null;
    try {
      final renderObject = findRenderObject();
      if (renderObject == null) return null;

      final translation = renderObject.getTransformTo(null).getTranslation();
      return renderObject.paintBounds.shift(
        Offset(translation.x, translation.y),
      );
    } catch (_) {
      return null;
    }
  }
}

extension TopBoundComparator on GlobalKey {
  int compareByTopBound(GlobalKey other) {
    final thisBounds = currentContext?.globalPaintBounds;
    final otherBounds = other.currentContext?.globalPaintBounds;
    if (thisBounds != null && otherBounds != null) {
      return thisBounds.top.compareTo(otherBounds.top);
    }
    if (thisBounds == null && otherBounds != null) return -1;
    if (thisBounds != null && otherBounds == null) return 1;
    return 0;
  }
}

VoidCallback debounce(VoidCallback func, Duration duration) {
  Timer? timer;
  return () {
    timer?.cancel();
    timer = Timer(duration, func);
  };
}

void Function(T) debounce1<T>(void Function(T) func, Duration duration) {
  Timer? timer;
  return (T arg) {
    timer?.cancel();
    timer = Timer(duration, () => func(arg));
  };
}

extension StringExtension on String {
  (String, String) splitLeadingWhitespace() {
    final idx = indexOf(RegExp(r'\S'));
    if (idx == -1) return ('', this);
    return (substring(0, idx), substring(idx));
  }

  String trimSuff(String suffix) {
    if (endsWith(suffix)) {
      return substring(0, length - suffix.length);
    }
    return this;
  }

  String trimPrefSuff(String prefix, String suffix) {
    if (startsWith(prefix) && endsWith(suffix)) {
      return substring(prefix.length, length - suffix.length);
    }
    return this;
  }

  String? detectLineBreak() {
    final idx = indexOf('\n');
    if (idx == -1) return null;
    if (idx > 0 && this[idx - 1] == '\r') {
      return '\r\n';
    }
    return '\n';
  }

  String withTrailingLineBreak() {
    final lineBreak = detectLineBreak() ?? '\n';
    return endsWith(lineBreak) ? this : '$this$lineBreak';
  }

  String joinPath(String next) {
    if (next.isEmpty) return this;
    if (isEmpty) return next;
    if (endsWith('/')) return '$this$next';
    return '$this/$next';
  }

  RegExp asRegex() {
    final escaped = RegExp.escape(this);
    return RegExp(escaped, unicode: true, caseSensitive: false);
  }

  String toSnakeCase() {
    final buffer = StringBuffer();
    for (final char in codeUnits) {
      if (char >= 65 && char <= 90) {
        if (buffer.isNotEmpty) {
          buffer.write('_');
        }
        buffer.writeCharCode(char + 32);
      } else {
        buffer.writeCharCode(char);
      }
    }
    return buffer.toString();
  }

  String toTitleCase() {
    final buffer = StringBuffer();
    var capitalizeNext = true;
    for (final char in codeUnits) {
      if (char == 32) {
        buffer.writeCharCode(char);
        capitalizeNext = true;
      } else if (capitalizeNext && char >= 97 && char <= 122) {
        buffer.writeCharCode(char - 32);
        capitalizeNext = false;
      } else {
        buffer.writeCharCode(char);
        capitalizeNext = false;
      }
    }
    return buffer.toString();
  }
}

extension UriUtil on Uri {
  bool sameDocument(Uri other) {
    if (host.toLowerCase() != other.host.toLowerCase()) return false;
    // Path case equivalence depends on the server so don't normalize case but
    // do trim trailing slashes
    if (path.trimSuff('/') != other.path.trimSuff('/')) return false;
    // We assume query params and fragments don't affect same-document-ness
    return true;
  }

  String toDisplayString() =>
      hasEmptyPath || path == '/' ? host : '$host${path.trimSuff('/')}';
}

extension BoolUtil on bool {
  int compareTo(bool other) {
    if (this == other) return 0;
    return this ? 1 : -1;
  }
}

Future<T> Function(U) sequentially<T, U>(Future<T> Function(U) fn) {
  Future<T>? current;
  return (U arg) {
    current = current?.then((_) => fn(arg)) ?? fn(arg);
    return current!;
  };
}

Future<T> Function(U) sequentiallyWithLockfile<T, U>(
  FutureOr<File> lockfileFuture,
  Future<T> Function(U) fn,
) {
  return (U arg) async {
    final lockfile = await lockfileFuture;
    while (true) {
      try {
        lockfile.createSync(exclusive: true);
        try {
          return await fn(arg);
        } finally {
          lockfile.deleteSync();
        }
      } on FileSystemException {
        // Someone else acquired the lock; wait and retry.
        await Future<void>.delayed(const Duration(milliseconds: 50));
      }
    }
  };
}

extension DateTimeUtil on DateTime {
  bool isSameDayAs(DateTime other) =>
      year == other.year && month == other.month && day == other.day;

  DateTime startOfDay() =>
      copyWith(hour: 0, minute: 0, second: 0, millisecond: 0, microsecond: 0);

  DateTime nextDay() => copyWith(day: day + 1);

  bool isStartOfDay() =>
      hour == 0 &&
      minute == 0 &&
      second == 0 &&
      millisecond == 0 &&
      microsecond == 0;
}

Future<void> awaitFrameWhere(bool Function() predicate) {
  final result = Completer<void>();

  void checkAfterFrame(Duration _) {
    if (predicate()) {
      result.complete();
    } else {
      WidgetsBinding.instance.addPostFrameCallback(checkAfterFrame);
    }
  }

  WidgetsBinding.instance.addPostFrameCallback(checkAfterFrame);

  return result.future;
}

Future<ModalRoute<dynamic>?> awaitRouteTransition(BuildContext context) async {
  final route = ModalRoute.of(context);
  final animation = route?.animation;
  if (animation == null || animation.status == .completed) return route;

  final completer = Completer<void>();
  void listener(AnimationStatus status) {
    // A newly pushed route can still be in the dismissed state on its first
    // frame, especially on Android. Wait for its entrance transition instead
    // of mistaking that initial state for a completed transition.
    final hasLeftRoute = status == .dismissed && route?.isCurrent != true;
    if ((status == .completed || hasLeftRoute) && !completer.isCompleted) {
      animation.removeStatusListener(listener);
      completer.complete();
    }
  }

  animation.addStatusListener(listener);
  // Cover a transition that completed between the initial check and listener
  // registration.
  listener(animation.status);
  await completer.future;

  return route;
}
