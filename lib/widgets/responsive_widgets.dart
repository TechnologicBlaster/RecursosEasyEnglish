import 'package:flutter/material.dart';
import '../utils/responsive_utils.dart';

// Widget para texto responsivo
class ResponsiveText extends StatelessWidget {
  final String text;
  final double? size;
  final FontWeight? fontWeight;
  final Color? color;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  final TextStyle? style;
  
  const ResponsiveText(
    this.text, {
    super.key,
    this.size,
    this.fontWeight,
    this.color,
    this.textAlign,
    this.maxLines,
    this.overflow,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    final baseStyle = style ?? const TextStyle();
    final scaledSize = size != null ? context.st(size!) : null;
    
    return Text(
      text,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
      style: baseStyle.copyWith(
        fontSize: scaledSize ?? baseStyle.fontSize,
        fontWeight: fontWeight ?? baseStyle.fontWeight,
        color: color ?? baseStyle.color,
      ),
    );
  }
}

// Widget para botón responsivo
class ResponsiveButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;
  final IconData? icon;
  final Color? color;
  final Color? textColor;
  final double? height;
  final double? width;
  final double? borderRadius;
  final bool isOutlined;
  
  const ResponsiveButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon,
    this.color,
    this.textColor,
    this.height,
    this.width,
    this.borderRadius,
    this.isOutlined = false,
  });

  @override
  Widget build(BuildContext context) {
    final buttonHeight = height ?? context.sb(60);
    final buttonWidth = width ?? double.infinity;
    final buttonRadius = borderRadius ?? context.sb(12);
    
    if (isOutlined) {
      return SizedBox(
        height: buttonHeight,
        width: buttonWidth,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: textColor ?? color,
            side: BorderSide(color: color ?? Colors.blue, width: context.sb(2)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(buttonRadius),
            ),
          ),
          child: icon != null
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(icon, size: context.si(20)),
                    SizedBox(width: context.ss(8)),
                    ResponsiveText(text, size: context.st(16)),
                  ],
                )
              : ResponsiveText(text, size: context.st(16)),
        ),
      );
    }
    
    return SizedBox(
      height: buttonHeight,
      width: buttonWidth,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: textColor ?? Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(buttonRadius),
          ),
        ),
        child: icon != null
            ? Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, size: context.si(20)),
                  SizedBox(width: context.ss(8)),
                  ResponsiveText(text, size: context.st(16)),
                ],
              )
            : ResponsiveText(text, size: context.st(16)),
      ),
    );
  }
}

// Widget para tarjeta responsiva
class ResponsiveCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets? padding;
  final double? elevation;
  final Color? color;
  final double? borderRadius;
  
  const ResponsiveCard({
    super.key,
    required this.child,
    this.padding,
    this.elevation,
    this.color,
    this.borderRadius,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: elevation ?? context.sb(4),
      color: color,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius ?? context.sb(15)),
      ),
      child: Padding(
        padding: padding ?? EdgeInsets.all(context.ss(16)),
        child: child,
      ),
    );
  }
}

// Widget para grid responsivo
class ResponsiveGrid extends StatelessWidget {
  final List<Widget> children;
  final double? spacing;
  final double? runSpacing;
  final int? mobileCount;
  final int? tabletCount;
  final int? desktopCount;
  
  const ResponsiveGrid({
    super.key,
    required this.children,
    this.spacing,
    this.runSpacing,
    this.mobileCount,
    this.tabletCount,
    this.desktopCount,
  });

  @override
  Widget build(BuildContext context) {
    final crossAxisCount = context.gridCount(
      mobile: mobileCount ?? 2,
      tablet: tabletCount ?? 3,
      desktop: desktopCount ?? 4,
    );
    
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: spacing ?? context.ss(12),
        mainAxisSpacing: runSpacing ?? context.ss(12),
        childAspectRatio: context.isMobile ? 1.2 : 1.5,
      ),
      itemCount: children.length,
      itemBuilder: (context, index) => children[index],
    );
  }
}

// Widget para contenedor responsivo
class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsets? padding;
  final EdgeInsets? margin;
  final Color? color;
  final double? borderRadius;
  final List<BoxShadow>? boxShadow;
  final Decoration? decoration;
  
  const ResponsiveContainer({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.color,
    this.borderRadius,
    this.boxShadow,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width != null ? context.w(width!) : null,
      height: height != null ? context.h(height!) : null,
      padding: padding ?? EdgeInsets.all(context.ss(16)),
      margin: margin ?? EdgeInsets.symmetric(
        horizontal: context.w(2),
        vertical: context.h(1),
      ),
      decoration: decoration ??
          BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(borderRadius ?? context.sb(12)),
            boxShadow: boxShadow,
          ),
      child: child,
    );
  }
}