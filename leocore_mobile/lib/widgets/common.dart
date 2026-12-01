import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../data/mock_data.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/tokens.dart';
import '../utils/money.dart';

/// The LeoCore "2×2" logo mark. [size] is the whole square edge.
class LcLogo extends StatelessWidget {
  final double size;
  final Color? bg;
  const LcLogo({super.key, this.size = 38, this.bg});

  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    final cell = size * 0.21;
    final gap = size * 0.066;
    Widget sq(Color c, {double? s}) => Container(
          width: s ?? cell,
          height: s ?? cell,
          decoration: BoxDecoration(color: c, borderRadius: BorderRadius.circular(cell * 0.28)),
        );
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: bg ?? lc.prim,
        borderRadius: BorderRadius.circular(size * 0.26),
      ),
      child: Center(
        child: SizedBox(
          width: cell * 2 + gap,
          height: cell * 2 + gap,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [sq(Colors.white), SizedBox(width: gap), sq(Colors.transparent)]),
              SizedBox(height: gap),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [sq(Colors.white), SizedBox(width: gap), sq(lc.gold, s: cell * 0.72)],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Wordmark "LeoCore" with the gold "Core".
class LcWordmark extends StatelessWidget {
  final double size;
  final Color inkColor;
  final Color goldColor;
  const LcWordmark({super.key, this.size = 30, required this.inkColor, required this.goldColor});

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: TextStyle(fontSize: size, fontWeight: FontWeight.w700, letterSpacing: -0.3, color: inkColor),
        children: [
          const TextSpan(text: 'Leo'),
          TextSpan(text: 'Core', style: TextStyle(color: goldColor)),
        ],
      ),
    );
  }
}

/// Standard card container: card surface, 1px line border, 14 radius, soft shadow.
class LcCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double radius;
  final VoidCallback? onTap;
  final bool shadow;
  const LcCard({
    super.key,
    required this.child,
    this.padding,
    this.radius = 14,
    this.onTap,
    this.shadow = false,
  });

  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    final content = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: lc.card,
        border: Border.all(color: lc.line),
        borderRadius: BorderRadius.circular(radius),
        boxShadow: shadow ? lc.shadow : null,
      ),
      child: child,
    );
    if (onTap == null) return content;
    return GestureDetector(onTap: onTap, behavior: HitTestBehavior.opaque, child: content);
  }
}

/// Money value with 3 decimals + tabular figures and an optional small unit.
class MoneyText extends StatelessWidget {
  final num value;
  final double size;
  final Color? color;
  final String? unit; // e.g. "BHD"
  final FontWeight weight;
  const MoneyText(this.value, {super.key, this.size = 21, this.color, this.unit, this.weight = FontWeight.w700});

  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    return Row(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          Money.fmt(value),
          style: TextStyle(
            fontSize: size,
            fontWeight: weight,
            color: color ?? lc.ink,
            fontFeatures: const [FontFeature.tabularFigures()],
          ),
        ),
        if (unit != null) ...[
          const SizedBox(width: 4),
          Text(unit!, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: lc.mut)),
        ],
      ],
    );
  }
}

/// Small uppercase, letter-spaced, muted section label.
class SectionLabel extends StatelessWidget {
  final String text;
  final double size;
  const SectionLabel(this.text, {super.key, this.size = 12});
  @override
  Widget build(BuildContext context) {
    return Text(
      text.toUpperCase(),
      style: TextStyle(
        fontSize: size,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.9,
        color: context.lc.mut,
      ),
    );
  }
}

/// A rounded 99px pill chip used for badges (stock, aging, deltas).
class Pill extends StatelessWidget {
  final String text;
  final Color bg;
  final Color fg;
  final double size;
  const Pill(this.text, {super.key, required this.bg, required this.fg, this.size = 10.5});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(99)),
      child: Text(text, style: TextStyle(fontSize: size, fontWeight: FontWeight.w700, color: fg)),
    );
  }
}

/// Stock badge derived from a product's on-hand qty.
class StockBadge extends StatelessWidget {
  final Product product;
  final double size;
  const StockBadge(this.product, {super.key, this.size = 10.5});
  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    // Only hide when stock is genuinely unknown; a negative on-hand (oversold)
    // is real and shows as out of stock.
    if (product.stock <= kUnknownStock) return const SizedBox.shrink();
    final level = stockLevelOf(product.stock);
    final (label, bg, fg) = switch (level) {
      StockLevel.out => (context.tr('Out of stock'), lc.badbg, lc.bad),
      StockLevel.low => ('${context.tr('Low')} · ${product.stockWithUnit(product.stock)}', lc.warnbg, lc.warn),
      StockLevel.inStock => ('${context.tr('In stock')} · ${product.stockWithUnit(product.stock)}', lc.okbg, lc.ok),
    };
    return Pill(label, bg: bg, fg: fg, size: size);
  }
}

/// Circular icon button in a card chrome (used for back / header actions).
class IconChip extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;
  final double size;
  final Color? bg;
  final Color? fg;
  final Border? border;
  final bool busy;
  const IconChip(this.icon, {super.key, this.onTap, this.size = 42, this.bg, this.fg, this.border, this.busy = false});
  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    final tint = fg ?? lc.ink;
    return GestureDetector(
      onTap: busy ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: bg ?? lc.card,
          borderRadius: BorderRadius.circular(12),
          border: border ?? Border.all(color: lc.line),
        ),
        child: busy
            ? SizedBox(
                width: size * 0.4,
                height: size * 0.4,
                child: CircularProgressIndicator(strokeWidth: 2.2, color: tint),
              )
            : Icon(icon, size: size * 0.44, color: tint),
      ),
    );
  }
}

/// Colored square thumbnail with two-letter initials (products / cart lines).
class InitialsThumb extends StatelessWidget {
  final Product product;
  final double size;
  final double fontSize;
  const InitialsThumb(this.product, {super.key, this.size = 48, this.fontSize = 14});
  @override
  Widget build(BuildContext context) {
    final color = LcColors.catColors[product.cat] ?? context.lc.prim;
    return Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(size * 0.23)),
      child: Text(
        MockData.initials(product.name),
        style: TextStyle(fontSize: fontSize, fontWeight: FontWeight.w700, color: Colors.white),
      ),
    );
  }
}

/// Full-width primary (oxblood) button.
class PrimaryButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final IconData? icon;
  final double height;
  final bool busy;
  const PrimaryButton(this.label, {super.key, this.onTap, this.icon, this.height = 52, this.busy = false});
  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    return GestureDetector(
      onTap: busy ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: busy ? lc.prim.withValues(alpha: 0.7) : lc.prim,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [BoxShadow(color: lc.prim.withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: busy
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(strokeWidth: 2.4, color: Colors.white),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[Icon(icon, color: Colors.white, size: 20), const SizedBox(width: 9)],
                  Text(label, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Colors.white)),
                ],
              ),
      ),
    );
  }
}

/// Outlined secondary button (oxblood outline + tint text).
class OutlineButton2 extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final Color? borderColor;
  final double height;
  final bool busy;
  const OutlineButton2(this.label, {super.key, this.onTap, this.borderColor, this.height = 52, this.busy = false});
  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    return GestureDetector(
      onTap: busy ? null : onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: height,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor ?? lc.prim, width: 1.5),
        ),
        child: busy
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(strokeWidth: 2.2, color: lc.tprim),
              )
            : Text(label, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: lc.tprim)),
      ),
    );
  }
}

/// A 2-option segmented control (Details/Ledger, Low/Dead, Light/Dark, En/Ar).
class Segmented extends StatelessWidget {
  final List<String> options;
  final int selected;
  final ValueChanged<int> onSelect;
  final double height;
  const Segmented({super.key, required this.options, required this.selected, required this.onSelect, this.height = 38});
  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(color: lc.soft, borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          for (var i = 0; i < options.length; i++)
            Expanded(
              child: GestureDetector(
                onTap: () => onSelect(i),
                behavior: HitTestBehavior.opaque,
                child: Container(
                  height: height,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: selected == i ? lc.card : Colors.transparent,
                    borderRadius: BorderRadius.circular(9),
                    boxShadow: selected == i
                        ? [BoxShadow(color: Colors.black.withValues(alpha: 0.12), blurRadius: 3, offset: const Offset(0, 1))]
                        : null,
                  ),
                  child: Text(
                    options[i],
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: selected == i ? lc.ink : lc.mut,
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Reusable search field used on Products / Customers.
class SearchField extends StatelessWidget {
  final String hint;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  const SearchField({super.key, required this.hint, this.controller, this.onChanged});
  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    return Container(
      height: 46,
      padding: const EdgeInsets.symmetric(horizontal: 13),
      decoration: BoxDecoration(color: lc.card, border: Border.all(color: lc.line), borderRadius: BorderRadius.circular(12)),
      child: Row(
        children: [
          Icon(Icons.search, size: 18, color: lc.mut),
          const SizedBox(width: 9),
          Expanded(
            child: TextField(
              onChanged: onChanged,
              controller: controller,
              style: TextStyle(fontSize: 14.5, color: lc.ink),
              decoration: InputDecoration(
                isDense: true,
                border: InputBorder.none,
                hintText: hint,
                hintStyle: TextStyle(fontSize: 14.5, color: lc.mut),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Header used on drill-down screens: back chip + title/subtitle + trailing.
class ScreenHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final VoidCallback? onBack;
  final List<Widget> actions;
  final double topPad;
  const ScreenHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.onBack,
    this.actions = const [],
    this.topPad = 60,
  });

  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    return Padding(
      padding: EdgeInsets.fromLTRB(16, topPad, 16, 8),
      child: Row(
        children: [
          if (onBack != null) ...[
            IconChip(Icons.arrow_back_ios_new, onTap: onBack),
            const SizedBox(width: 10),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700), maxLines: 1, overflow: TextOverflow.ellipsis),
                if (subtitle != null)
                  Text(subtitle!, style: TextStyle(fontSize: 12, color: lc.mut), maxLines: 1, overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          for (final a in actions) ...[const SizedBox(width: 8), a],
        ],
      ),
    );
  }
}

/// Loads a server image through the authenticated API pipeline (Bearer token +
/// rotating-refresh retry) and renders the bytes. Falls back to a placeholder
/// on failure. Uses a small in-memory cache so scrolling / rebuilds don't
/// re-download the same photo.
class AuthedNetworkImage extends StatefulWidget {
  final String url;
  final BoxFit fit;
  /// Compact mode (small thumbnails): tiny spinner, icon-only failure, no
  /// "Tap to retry" label that would overflow a small box.
  final bool compact;
  const AuthedNetworkImage({super.key, required this.url, this.fit = BoxFit.cover, this.compact = false});

  /// Process-lifetime cache of already-fetched image bytes, keyed by URL.
  static final Map<String, Uint8List> _cache = {};

  /// The picture's bytes — from the cache when already shown, else fetched
  /// through the same authenticated pipeline. Null when it can't be loaded.
  static Future<Uint8List?> bytesFor(AppState app, String url) async {
    final hit = _cache[url];
    if (hit != null) return hit;
    final raw = await app.api.getImageBytes(url);
    if (raw == null || raw.isEmpty) return null;
    return _cache[url] = Uint8List.fromList(raw);
  }

  @override
  State<AuthedNetworkImage> createState() => _AuthedNetworkImageState();
}

class _AuthedNetworkImageState extends State<AuthedNetworkImage> {
  Uint8List? _bytes;
  bool _loading = true;
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void didUpdateWidget(AuthedNetworkImage old) {
    super.didUpdateWidget(old);
    if (old.url != widget.url) _load();
  }

  Future<void> _load() async {
    final cached = AuthedNetworkImage._cache[widget.url];
    if (cached != null) {
      setState(() {
        _bytes = cached;
        _loading = false;
        _failed = false;
      });
      return;
    }
    setState(() {
      _loading = true;
      _failed = false;
    });
    final raw = await context.read<AppState>().api.getImageBytes(widget.url);
    if (!mounted) return;
    if (raw == null || raw.isEmpty) {
      setState(() {
        _loading = false;
        _failed = true;
      });
      return;
    }
    final bytes = Uint8List.fromList(raw);
    AuthedNetworkImage._cache[widget.url] = bytes;
    setState(() {
      _bytes = bytes;
      _loading = false;
      _failed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    if (_loading) {
      return Center(
        child: SizedBox(
          width: widget.compact ? 16 : 24,
          height: widget.compact ? 16 : 24,
          child: CircularProgressIndicator(color: lc.prim, strokeWidth: 2.2),
        ),
      );
    }
    if (_failed || _bytes == null) {
      return GestureDetector(
        onTap: _load,
        behavior: HitTestBehavior.opaque,
        child: Center(
          child: widget.compact
              ? Icon(Icons.image_not_supported_outlined, size: 20, color: lc.mut)
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(Icons.broken_image_outlined, size: 30, color: lc.mut),
                    const SizedBox(height: 6),
                    Text(context.tr('Tap to retry'), style: TextStyle(fontSize: 11, color: lc.mut)),
                  ],
                ),
        ),
      );
    }
    return Image.memory(_bytes!, fit: widget.fit, gaplessPlayback: true);
  }
}

/// A simple track+fill progress bar (warehouse stock, aging).
class BarTrack extends StatelessWidget {
  final double fraction; // 0..1
  final Color color;
  final double height;
  const BarTrack({super.key, required this.fraction, required this.color, this.height = 6});
  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    return ClipRRect(
      borderRadius: BorderRadius.circular(99),
      child: Container(
        height: height,
        color: lc.soft,
        child: FractionallySizedBox(
          alignment: Alignment.centerLeft,
          widthFactor: fraction.clamp(0, 1),
          child: Container(color: color),
        ),
      ),
    );
  }
}

/// Item code, supplier code and barcode on ONE line under an item name, each
/// in its own colour and without labels. A value repeating one already shown
/// is left out; a line too long for the row shrinks to fit instead of
/// wrapping or being cut off.
class ItemCodes extends StatelessWidget {
  final String code;
  final String supplierCode;
  final String barcode;
  /// The item's brand, shown FIRST and bold on the same line - the line scales down to fit, so a row never
  /// gets taller (lists and the count sheet keep as many items on screen as before).
  final String brand;
  final double size;
  const ItemCodes({super.key, required this.code, this.supplierCode = '', this.barcode = '', this.brand = '', this.size = 11.5});

  /// Item code / supplier code / barcode colours (light, dark).
  static Color codeColour(LcColors lc) => lc.tprim;
  static Color supplierColour(Brightness b) => b == Brightness.dark ? const Color(0xFFE0A94F) : const Color(0xFFA05A00);
  static Color barcodeColour(Brightness b) => b == Brightness.dark ? const Color(0xFF7FB2DB) : const Color(0xFF2F6690);

  @override
  Widget build(BuildContext context) {
    final lc = context.lc;
    final b = Theme.of(context).brightness;
    final parts = <(String, Color, FontWeight)>[];
    final seen = <String>{};
    void add(String v, Color c, [FontWeight w = FontWeight.w600]) {
      final t = v.trim();
      if (t.isEmpty || !seen.add(t.toLowerCase())) return;
      parts.add((t, c, w));
    }

    add(brand, lc.ink, FontWeight.w800);
    add(code, codeColour(lc));
    add(supplierCode, supplierColour(b));
    add(barcode, barcodeColour(b));
    if (parts.isEmpty) return const SizedBox.shrink();
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: Text.rich(
        TextSpan(children: [
          for (var i = 0; i < parts.length; i++) ...[
            if (i > 0) TextSpan(text: '  ·  ', style: TextStyle(color: lc.line)),
            TextSpan(text: parts[i].$1, style: TextStyle(color: parts[i].$2, fontWeight: parts[i].$3)),
          ],
        ]),
        maxLines: 1,
        softWrap: false,
        style: TextStyle(fontSize: size, fontWeight: FontWeight.w600, fontFeatures: const [FontFeature.tabularFigures()]),
      ),
    );
  }
}
