import 'package:flutter/material.dart';
import 'dart:ui';
import 'package:fargona_toyxona/constants/app_colors.dart';
import 'package:fargona_toyxona/constants/app_text_styles.dart';

// ─── Glass Button ─────────────────────────────────────────────────────────────
class GlassButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;
  final bool isLoading;
  final bool isPrimary;
  final IconData? icon;
  final double? width;
  final double height;

  const GlassButton({
    super.key, required this.text, this.onPressed,
    this.isLoading = false, this.isPrimary = true,
    this.icon, this.width, this.height = 54,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? double.infinity,
      height: height,
      child: isPrimary
          ? ElevatedButton(
              onPressed: isLoading ? null : onPressed,
              child: _child(),
            )
          : OutlinedButton(
              onPressed: isLoading ? null : onPressed,
              child: _child(),
            ),
    );
  }

  Widget _child() {
    if (isLoading) return const SizedBox(width: 22, height: 22,
        child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.textPrimary));
    if (icon != null) return Row(mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(icon, size: 20), const SizedBox(width: 8),
      Text(text, style: AppTextStyles.labelLarge),
    ]);
    return Text(text, style: AppTextStyles.labelLarge);
  }
}

// ─── App TextField ────────────────────────────────────────────────────────────
class AppTextField extends StatefulWidget {
  final String hint;
  final String? label;
  final TextEditingController? controller;
  final bool isPassword;
  final TextInputType keyboardType;
  final IconData? prefixIcon;
  final Widget? suffixWidget;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final int maxLines;

  const AppTextField({
    super.key, required this.hint, this.label, this.controller,
    this.isPassword = false, this.keyboardType = TextInputType.text,
    this.prefixIcon, this.suffixWidget, this.validator, this.onChanged,
    this.maxLines = 1,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _obscure = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: widget.isPassword && _obscure,
      keyboardType: widget.keyboardType,
      maxLines: widget.isPassword ? 1 : widget.maxLines,
      style: AppTextStyles.bodyLarge.copyWith(color: AppColors.textPrimary),
      validator: widget.validator,
      onChanged: widget.onChanged,
      decoration: InputDecoration(
        hintText: widget.hint,
        labelText: widget.label,
        prefixIcon: widget.prefixIcon != null
            ? Icon(widget.prefixIcon, color: AppColors.textHint, size: 20) : null,
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(_obscure ? Icons.visibility_outlined : Icons.visibility_off_outlined,
                    color: AppColors.textHint, size: 20),
                onPressed: () => setState(() => _obscure = !_obscure),
              )
            : widget.suffixWidget,
      ),
    );
  }
}

// ─── Venue Card ───────────────────────────────────────────────────────────────
class VenueCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String address;
  final int capacity;
  final String price;
  final double rating;
  final bool isFavorite;
  final bool isVerified;
  final VoidCallback onTap;
  final VoidCallback onFavorite;

  const VenueCard({
    super.key, required this.imageUrl, required this.name,
    required this.address, required this.capacity, required this.price,
    required this.rating, required this.isFavorite, required this.onTap,
    required this.onFavorite, this.isVerified = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: AppColors.backgroundCard,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppColors.glassBorder, width: 0.5),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.2),
              blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Stack(children: [
            ClipRRect(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
              child: Image.network(imageUrl, height: 200, width: double.infinity,
                fit: BoxFit.cover,
                loadingBuilder: (_, child, progress) => progress == null ? child
                    : Container(height: 200, color: AppColors.backgroundElevated,
                        child: const Center(child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.accent))),
                errorBuilder: (_, __, ___) => Container(height: 200,
                    color: AppColors.primaryMedium,
                    child: const Icon(Icons.image_outlined, color: AppColors.textHint, size: 48)),
              ),
            ),
            // Gradient overlay
            Positioned.fill(child: DecoratedBox(
              decoration: const BoxDecoration(
                gradient: AppColors.darkCardGradient,
                borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
              ),
            )),
            // Rating
            Positioned(top: 12, left: 12, child: _ratingBadge()),
            // Verified
            if (isVerified) Positioned(top: 12, left: 80, child: _verifiedBadge()),
            // Favorite
            Positioned(top: 8, right: 8, child: _favoriteBtn()),
          ]),
          Padding(padding: const EdgeInsets.all(16), child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(name, style: AppTextStyles.titleLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
              const SizedBox(height: 6),
              Row(children: [
                const Icon(Icons.location_on_outlined, size: 14, color: AppColors.accent),
                const SizedBox(width: 4),
                Expanded(child: Text(address, style: AppTextStyles.bodySmall, maxLines: 1, overflow: TextOverflow.ellipsis)),
              ]),
              const SizedBox(height: 12),
              Row(children: [
                _chip(Icons.people_outline, '$capacity kishi'),
                const SizedBox(width: 8),
                Expanded(child: _chip(Icons.monetization_on_outlined, price)),
              ]),
            ],
          )),
        ]),
      ),
    );
  }

  Widget _ratingBadge() => ClipRRect(borderRadius: BorderRadius.circular(8),
    child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(color: Colors.black45, borderRadius: BorderRadius.circular(8)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.star_rounded, color: AppColors.accentGold, size: 14),
          const SizedBox(width: 3),
          Text(rating.toStringAsFixed(1), style: AppTextStyles.bodySmall
              .copyWith(color: AppColors.textPrimary, fontWeight: FontWeight.w600)),
        ]),
      ),
    ));

  Widget _verifiedBadge() => ClipRRect(borderRadius: BorderRadius.circular(8),
    child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(color: Colors.black45, borderRadius: BorderRadius.circular(8)),
        child: Row(mainAxisSize: MainAxisSize.min, children: [
          const Icon(Icons.verified_rounded, color: AppColors.success, size: 14),
          const SizedBox(width: 3),
          Text('Verified', style: AppTextStyles.bodySmall.copyWith(color: AppColors.success)),
        ]),
      ),
    ));

  Widget _favoriteBtn() => ClipRRect(borderRadius: BorderRadius.circular(10),
    child: BackdropFilter(filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
      child: GestureDetector(onTap: onFavorite,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.black38, borderRadius: BorderRadius.circular(10)),
          child: Icon(isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
              color: isFavorite ? AppColors.error : AppColors.textPrimary, size: 20),
        ),
      ),
    ));

  Widget _chip(IconData icon, String label) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: AppColors.glassBackground,
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: AppColors.glassBorder, width: 0.5),
    ),
    child: Row(mainAxisSize: MainAxisSize.min, children: [
      Icon(icon, size: 13, color: AppColors.accent),
      const SizedBox(width: 4),
      Flexible(child: Text(label, style: AppTextStyles.bodySmall.copyWith(fontSize: 11),
          maxLines: 1, overflow: TextOverflow.ellipsis)),
    ]),
  );
}

// ─── Shimmer Card ─────────────────────────────────────────────────────────────
class ShimmerVenueCard extends StatefulWidget {
  const ShimmerVenueCard({super.key});
  @override
  State<ShimmerVenueCard> createState() => _ShimmerVenueCardState();
}

class _ShimmerVenueCardState extends State<ShimmerVenueCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))
      ..repeat();
    _animation = Tween<double>(begin: -1, end: 2).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() { _controller.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(animation: _animation, builder: (_, __) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(color: AppColors.backgroundCard,
            borderRadius: BorderRadius.circular(20)),
        child: Column(children: [
          ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              begin: Alignment(_animation.value - 1, 0),
              end: Alignment(_animation.value, 0),
              colors: const [AppColors.backgroundElevated, AppColors.backgroundCard,
                  AppColors.backgroundElevated],
            ).createShader(bounds),
            child: Container(height: 200, color: AppColors.backgroundElevated,
                decoration: const BoxDecoration(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(20)))),
          ),
          Padding(padding: const EdgeInsets.all(16), child: Column(
            crossAxisAlignment: CrossAxisAlignment.start, children: [
              _box(160, 16), const SizedBox(height: 8),
              _box(220, 12), const SizedBox(height: 12),
              Row(children: [_box(90, 28), const SizedBox(width: 8), _box(110, 28)]),
            ],
          )),
        ]),
      );
    });
  }

  Widget _box(double w, double h) => Container(width: w, height: h,
      decoration: BoxDecoration(color: AppColors.backgroundElevated,
          borderRadius: BorderRadius.circular(6)));
}

// ─── Section Header ───────────────────────────────────────────────────────────
class SectionHeader extends StatelessWidget {
  final String title;
  final String? actionText;
  final VoidCallback? onAction;
  const SectionHeader({super.key, required this.title, this.actionText, this.onAction});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
      Text(title, style: AppTextStyles.headlineSmall),
      if (actionText != null) TextButton(onPressed: onAction,
          child: Text(actionText!, style: AppTextStyles.labelMedium
              .copyWith(color: AppColors.accent))),
    ]),
  );
}

// ─── Empty State ──────────────────────────────────────────────────────────────
class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final String? buttonText;
  final VoidCallback? onButton;
  const EmptyState({super.key, required this.icon, required this.title,
      this.subtitle, this.buttonText, this.onButton});

  @override
  Widget build(BuildContext context) => Center(child: Padding(
    padding: const EdgeInsets.all(32),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Container(padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(color: AppColors.backgroundCard, shape: BoxShape.circle,
            border: Border.all(color: AppColors.glassBorder)),
        child: Icon(icon, size: 48, color: AppColors.textHint)),
      const SizedBox(height: 20),
      Text(title, style: AppTextStyles.headlineSmall, textAlign: TextAlign.center),
      if (subtitle != null) ...[const SizedBox(height: 8),
        Text(subtitle!, style: AppTextStyles.bodyMedium, textAlign: TextAlign.center)],
      if (buttonText != null) ...[const SizedBox(height: 24),
        GlassButton(text: buttonText!, onPressed: onButton, width: 200)],
    ]),
  ));
}

// ─── Info Tile ────────────────────────────────────────────────────────────────
class InfoTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;
  const InfoTile({super.key, required this.icon, required this.title, required this.value});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: AppColors.backgroundCard,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.glassBorder)),
    child: Row(children: [
      Container(padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(color: AppColors.accent.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8)),
        child: Icon(icon, color: AppColors.accent, size: 20)),
      const SizedBox(width: 12),
      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title, style: AppTextStyles.bodySmall),
        const SizedBox(height: 2),
        Text(value, style: AppTextStyles.titleMedium),
      ])),
    ]),
  );
}
