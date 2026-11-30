// ultrahand design handoff: the measuring step for Flutter apps.
//
// Copy this file into an app's test/ folder (or import it by path) and call uhMeasure from a
// widget test once a screen is pumped. It writes inspect-<name>.json and anchors-<name>.json,
// the files `node shared/handoff/diff.mjs --measured <dir>` checks against design/<flow>/spec.json.
// Name each run <screen>.<preset>[.<state>][.dark], e.g. lists.small or lists.small.empty.dark.
//
// Anchors are Semantics / SliverSemantics widgets with an identifier that matches the spec's
// anchor (see shared/handoff/README.md). Needs only flutter_test.
import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:flutter/cupertino.dart' show CupertinoTextField;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

/// Measures what [tester] shows now and writes inspect-[name].json and anchors-[name].json to
/// [out] (default: the UH_MEASURE_OUT environment variable, else build/uh_measure).
///
/// Every vertical or horizontal list that scrolls is scrolled through and measured again, so
/// rows and anchors a lazy list hasn't built yet aren't read as missing; boxes are given as at
/// the scroll offsets the screen had, and the offsets are put back afterwards.
Future<void> uhMeasure(WidgetTester tester, String name, {Directory? out}) async {
  final dir = out ?? Directory(Platform.environment['UH_MEASURE_OUT'] ?? 'build/uh_measure');
  dir.createSync(recursive: true);
  final semantics = tester.ensureSemantics();
  try {
    await tester.pump();
    final merged = _Merged(_Pass.take(tester, null, 0));
    for (final s in _scrollables(tester)) {
      final p = s.position;
      final start = p.pixels;
      for (var n = 0; p.pixels < p.maxScrollExtent - 0.5 && n < 200; n++) {
        p.jumpTo(math.min(p.pixels + p.viewportDimension * 0.8, p.maxScrollExtent));
        await tester.pump();
        merged.add(_Pass.take(tester, s, p.pixels - start));
      }
      p.jumpTo(start);
      await tester.pump();
    }

    final size = tester.view.physicalSize / tester.view.devicePixelRatio;
    final viewport = [size.width.round(), size.height.round()];
    final anchors = [
      for (final (i, a) in merged.anchors.indexed) a.toJson(i),
    ];
    final elements = [for (final e in merged.elements) e.toJson()];
    File('${dir.path}/inspect-$name.json')
        .writeAsStringSync(jsonEncode({'viewport': viewport, 'elements': elements}));
    File('${dir.path}/anchors-$name.json')
        .writeAsStringSync(jsonEncode({'viewport': viewport, 'rem': 16, 'anchors': anchors}));
  } finally {
    semantics.dispose();
  }
}

/// The scrollables on screen that can move, outermost first.
List<ScrollableState> _scrollables(WidgetTester tester) {
  final found = <ScrollableState>[];
  _walk(tester.binding.rootElement!, (e, _) {
    if (e is StatefulElement && e.state is ScrollableState) {
      final s = e.state as ScrollableState;
      if (s.position.hasContentDimensions && s.position.maxScrollExtent > 0.5) found.add(s);
    }
    return true;
  });
  return found;
}

/// Visits the elements on stage, depth first; [visit] returns false to skip an element's children.
void _walk(Element root, bool Function(Element e, List<Element> path) visit) {
  final path = <Element>[];
  void go(Element e) {
    if (!visit(e, path)) return;
    path.add(e);
    e.debugVisitOnstageChildren(go);
    path.removeLast();
  }

  go(root);
}

String? _identifier(Widget w) {
  final id = switch (w) {
    Semantics() => w.properties.identifier,
    SliverSemantics() => w.properties.identifier,
    _ => null,
  };
  return id == null || id.isEmpty ? null : id;
}

String _norm(String s) => s.replaceAll(RegExp(r'\s+'), ' ').trim();

bool _isIcon(TextSpan? span) {
  if (span == null) return false;
  final family = span.style?.fontFamily ?? '';
  final t = span.toPlainText();
  return family.contains('Icons') || (t.isNotEmpty && t.runes.every((r) => r >= 0xE000 && r <= 0xF8FF));
}

/// Whether an ancestor (up to the root) makes [ro] invisible: opacity 0.
bool _hidden(RenderObject ro) {
  for (RenderObject? p = ro; p != null; p = p.parent) {
    if (p is RenderOpacity && p.opacity == 0) return true;
    if (p is RenderSliverOpacity && p.opacity == 0) return true;
    if (p is RenderAnimatedOpacityMixin && p.opacity.value == 0) return true;
  }
  return false;
}

bool _isPinned(RenderObject p) =>
    p is RenderSliverPinnedPersistentHeader || RegExp(r'Pinned|ResizingHeader').hasMatch(p.runtimeType.toString());

Axis _axisOf(RenderObject viewport) {
  if (viewport is RenderViewportBase) return viewport.axis;
  try {
    return axisDirectionToAxis((viewport as dynamic).axisDirection as AxisDirection);
  } catch (_) {
    return Axis.vertical;
  }
}

/// Whether [ro] stays put while the page scrolls: no vertical scroll view above it, or a
/// pinned sliver (a pinned header) between it and each one.
bool _sticky(RenderObject ro) {
  var pinned = false;
  for (RenderObject? p = ro.parent; p != null; p = p.parent) {
    if (_isPinned(p)) pinned = true;
    if (p is RenderAbstractViewport) {
      if (_axisOf(p) == Axis.vertical && !pinned) return false;
      pinned = false;
    }
  }
  return true;
}

/// Whether [ro] moves when [viewport] scrolls: it's inside it and not pinned within it.
bool _movesWith(RenderObject ro, RenderObject viewport) {
  var pinned = false;
  for (RenderObject? p = ro.parent; p != null; p = p.parent) {
    if (_isPinned(p)) pinned = true;
    if (identical(p, viewport)) return !pinned;
    if (p is RenderAbstractViewport) pinned = false;
  }
  return false;
}

RenderObject? _viewportOf(ScrollableState s) {
  final queue = <RenderObject>[if (s.context.findRenderObject() case final ro?) ro];
  while (queue.isNotEmpty) {
    final ro = queue.removeAt(0);
    if (ro is RenderAbstractViewport) return ro;
    ro.visitChildren(queue.add);
  }
  return null;
}

/// A box in screen coordinates: [left, top, width, height]. A sliver's box is its whole extent,
/// off-screen parts included, as a web element's is.
Rect? _rect(RenderObject ro) {
  if (!ro.attached) return null;
  Rect local;
  if (ro is RenderBox) {
    if (!ro.hasSize) return null;
    local = Offset.zero & ro.size;
  } else if (ro is RenderSliver) {
    final g = ro.geometry;
    if (g == null) return null;
    final c = ro.constraints;
    local = c.axisDirection == AxisDirection.down
        ? Rect.fromLTWH(0, -c.scrollOffset, c.crossAxisExtent, g.scrollExtent)
        : c.axisDirection == AxisDirection.right
            ? Rect.fromLTWH(-c.scrollOffset, 0, g.scrollExtent, c.crossAxisExtent)
            : ro.paintBounds;
  } else {
    return null;
  }
  return MatrixUtils.transformRect(ro.getTransformTo(null), local);
}

String _hex(Color c) =>
    '#${[c.r, c.g, c.b].map((v) => (v * 255).round().clamp(0, 255).toRadixString(16).padLeft(2, '0')).join()}';

/// The colour behind [ro]: the fills of its ancestors, blended down to the first opaque one.
Color _behind(RenderObject ro) {
  final fills = <Color>[];
  for (RenderObject? p = ro; p != null; p = p.parent) {
    Color? c;
    if (p is RenderPhysicalModel) c = p.color;
    if (p is RenderPhysicalShape) c = p.color;
    if (p is RenderDecoratedBox && p.position == DecorationPosition.background) {
      final d = p.decoration;
      if (d is BoxDecoration) c = d.color;
      if (d is ShapeDecoration) c = d.color;
    }
    if (p.runtimeType.toString() == '_RenderColoredBox') c = (p as dynamic).color as Color;
    if (c == null || c.a == 0) continue;
    fills.add(c);
    if (c.a >= 1) break;
  }
  return fills.reversed.fold(const Color(0xFFFFFFFF), (under, top) => Color.alphaBlend(top, under));
}

const _navTiles = {'_RailDestination', '_BottomNavigationTile'};
const _navBars = {NavigationRail, BottomNavigationBar, Scaffold};

/// An anchor as one pass measured it.
class _Anchor {
  _Anchor(this.a, this.order, this.rendered, this.box, this.sticky, this.text, this.label, this.placeholder);

  final String a;
  final (int, int) order; // semantics traversal position, then tree position
  final bool rendered;
  Rect? box;
  final bool sticky;
  final String text;
  final String label;
  final String? placeholder;

  Map<String, Object?> toJson(int i) => {
        'a': a,
        'i': i,
        'rendered': rendered,
        'box': box == null ? null : _round(box!),
        'sticky': sticky,
        'text': text,
        if (label.isNotEmpty && label != text) 'label': label,
        if (placeholder != null) 'placeholder': placeholder,
      };
}

/// A piece of text on screen with its colours and type.
class _Text {
  _Text(this.uh, this.text, this.style, this.fg, this.bg, this.box);

  final String? uh;
  final String text;
  final TextStyle style;
  final Color fg, bg;
  Rect box;

  Map<String, Object?> toJson() {
    final size = style.fontSize ?? 14;
    return {
      if (uh != null) 'uh': uh,
      'text': text.length > 50 ? text.substring(0, 50) : text,
      'font': '${_num(size)}/${style.fontWeight?.value ?? 400}',
      if (style.fontFamily != null) 'family': style.fontFamily,
      if (style.height != null) 'lineHeight': (style.height! * size * 100).round() / 100,
      'fg': _hex(fg),
      'bg': _hex(bg),
      'box': _round(box),
    };
  }
}

num _num(double v) {
  final r = (v * 10).round() / 10;
  return r == r.roundToDouble() ? r.round() : r;
}

List<int> _round(Rect r) => [r.left, r.top, r.width, r.height].map((v) => v.round()).toList();

bool _near(Rect? a, Rect? b) =>
    a != null && b != null && (a.left - b.left).abs() < 1.5 && (a.top - b.top).abs() < 1.5 &&
    (a.width - b.width).abs() < 1.5 && (a.height - b.height).abs() < 1.5;

/// One measurement of the screen, with boxes moved back by how far [scrolled] has scrolled.
class _Pass {
  _Pass(this.anchors, this.elements);

  final List<_Anchor> anchors;
  final List<_Text> elements;

  static _Pass take(WidgetTester tester, ScrollableState? scrolled, double delta) {
    final root = tester.binding.rootElement!;
    final viewport = scrolled == null ? null : _viewportOf(scrolled);
    final axis = scrolled?.position.axis;
    Rect? back(RenderObject ro, Rect? r) {
      if (r == null || viewport == null || delta == 0 || !_movesWith(ro, viewport)) return r;
      return r.shift(axis == Axis.vertical ? Offset(0, delta) : Offset(delta, 0));
    }

    // Semantics traversal order: each render object's first node, in its subtree or above it.
    final order = <int, int>{};
    void walkNodes(SemanticsNode n) {
      order[n.id] = order.length;
      for (final c in n.debugListChildrenInOrder(DebugSemanticsDumpOrder.traversalOrder)) {
        walkNodes(c);
      }
    }

    final semanticsRoot = tester.binding.renderViews.first.owner?.semanticsOwner?.rootSemanticsNode;
    if (semanticsRoot != null) walkNodes(semanticsRoot);
    final firstBelow = <RenderObject, int>{};
    int? below(RenderObject ro) {
      if (firstBelow.containsKey(ro)) return firstBelow[ro];
      int? best = ro.debugSemantics == null ? null : order[ro.debugSemantics!.id];
      ro.visitChildren((c) {
        final v = below(c);
        if (v != null && (best == null || v < best!)) best = v;
      });
      if (best != null) firstBelow[ro] = best!;
      return best;
    }

    for (final rv in tester.binding.renderViews) {
      below(rv);
    }
    int traversal(RenderObject ro) {
      for (RenderObject? p = ro; p != null; p = p.parent) {
        final v = p == ro ? firstBelow[p] : (p.debugSemantics == null ? null : order[p.debugSemantics!.id]);
        if (v != null) return v;
      }
      return 1 << 30;
    }

    // The accessible name: the anchor's own node or the first one below it with a label, else
    // the node it's merged into.
    String labelOf(RenderObject ro) {
      String? found;
      void down(RenderObject r) {
        if (found != null) return;
        final l = r.debugSemantics?.getSemanticsData().label ?? '';
        if (l.isNotEmpty) {
          found = l;
          return;
        }
        r.visitChildren(down);
      }

      down(ro);
      if (found == null) {
        for (RenderObject? p = ro.parent; p != null; p = p.parent) {
          final n = p.debugSemantics;
          if (n == null) continue;
          if (n.mergeAllDescendantsIntoThisNode) found = n.getSemanticsData().label;
          break;
        }
      }
      return _norm(found ?? '');
    }

    // Anchors, and for nav items the destination they sit in (where their words are).
    final anchors = <_Anchor>[];
    final ownerOf = <Element, String>{};
    var position = 0;
    _walk(root, (e, path) {
      position++;
      final id = _identifier(e.widget);
      if (id == null) return true;
      Element source = e;
      for (final p in path.reversed) {
        if (_identifier(p.widget) != null || _navBars.contains(p.widget.runtimeType)) break;
        if (_navTiles.contains(p.widget.runtimeType.toString())) {
          source = p;
          break;
        }
      }
      ownerOf[source] = id;
      final ro = e.renderObject;
      final box = source.renderObject;
      if (ro == null || box == null) return true;
      final words = _Words()..collect(source);
      final rect = _rect(box);
      final rendered = rect != null && rect.width > 0 && rect.height > 0 && !_hidden(box);
      final text = _norm(words.parts.where((t) => t.isNotEmpty).join(' '));
      anchors.add(_Anchor(id, (traversal(ro), position), rendered, rendered ? back(box, rect) : null,
          rendered && _sticky(box), text, labelOf(ro), words.placeholder));
      return true;
    });
    anchors.sort((a, b) => a.order.$1 != b.order.$1 ? a.order.$1 - b.order.$1 : a.order.$2 - b.order.$2);

    // Text on screen, tied to the nearest anchor around it.
    final elements = <_Text>[];
    final owners = <String>[];
    void visit(Element e) {
      final id = ownerOf[e];
      if (id != null) owners.add(id);
      final ro = e is RenderObjectElement ? e.renderObject : null;
      TextSpan? span;
      if (ro is RenderParagraph && ro.text is TextSpan) span = ro.text as TextSpan;
      if (ro is RenderEditable && ro.text is TextSpan) span = ro.text as TextSpan;
      final text = span?.toPlainText() ?? '';
      if (ro is RenderBox && ro.hasSize && span != null && text.trim().isNotEmpty && !_isIcon(span) && !_hidden(ro)) {
        final style = span.style ?? const TextStyle();
        final bg = _behind(ro);
        final fg = Color.alphaBlend(style.color ?? const Color(0xFF000000), bg);
        elements.add(_Text(owners.isEmpty ? null : owners.last, _norm(text), style, fg, bg, back(ro, _rect(ro))!));
      }
      e.debugVisitOnstageChildren(visit);
      if (id != null) owners.removeLast();
    }

    visit(root);
    return _Pass(anchors, elements);
  }
}

/// The words under an anchor: shown text and a text field's label and value, plus its hint as
/// the placeholder. Icons don't count.
class _Words {
  final parts = <String>[];
  String? placeholder;

  void collect(Element e) {
    final w = e.widget;
    if (w is Icon || w is ImageIcon) return;
    if (w is TextField || w is CupertinoTextField || w is SearchBar) {
      final (label, hint) = switch (w) {
        TextField(:final decoration) => (decoration?.labelText, decoration?.hintText),
        CupertinoTextField(:final placeholder) => (null, placeholder),
        SearchBar(:final hintText) => (null, hintText),
        _ => (null, null),
      };
      if (label != null) parts.add(label);
      _value(e);
      placeholder ??= hint;
      return;
    }
    if (w is EditableText) {
      parts.add(w.controller.text);
      return;
    }
    if (w is RichText) {
      final ro = e.renderObject;
      if (w.text is TextSpan && _isIcon(w.text as TextSpan)) return;
      if (ro != null && _hidden(ro)) return;
      parts.add(w.text.toPlainText());
      return;
    }
    e.debugVisitOnstageChildren(collect);
  }

  void _value(Element e) {
    var done = false;
    void find(Element c) {
      if (done) return;
      if (c.widget is EditableText) {
        parts.add((c.widget as EditableText).controller.text);
        done = true;
        return;
      }
      c.visitChildren(find);
    }

    e.visitChildren(find);
  }
}

/// Passes merged: an anchor or text a later pass found is added where it falls in the order,
/// unless an earlier pass already had it at the same place.
class _Merged {
  _Merged(_Pass first)
      : anchors = [...first.anchors],
        elements = [...first.elements];

  final List<_Anchor> anchors;
  final List<_Text> elements;

  void add(_Pass pass) {
    var cursor = -1;
    for (final a in pass.anchors) {
      final same = anchors.indexWhere((b) =>
          b.a == a.a && ((a.rendered && b.rendered && _near(a.box, b.box)) || (!a.rendered && !b.rendered)));
      if (same >= 0) {
        cursor = same;
        continue;
      }
      if (!a.rendered) {
        // Not shown in this pass: keep it only if no pass has seen the anchor at all.
        if (anchors.any((b) => b.a == a.a)) continue;
      } else {
        // Shown now where an earlier pass had it unrendered: replace that record.
        final hidden = anchors.indexWhere((b) => b.a == a.a && !b.rendered);
        if (hidden >= 0) {
          anchors[hidden] = a;
          cursor = hidden;
          continue;
        }
      }
      anchors.insert(++cursor, a);
    }
    for (final t in pass.elements) {
      if (!elements.any((e) => e.uh == t.uh && e.text == t.text && _near(e.box, t.box))) elements.add(t);
    }
  }
}
