/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/widgets.dart';

class $AssetsIconsGen {
  const $AssetsIconsGen();

  /// File path: assets/icons/ic_hajj_person.png
  AssetGenImage get icHajjPerson =>
      const AssetGenImage('assets/icons/ic_hajj_person.png');

  /// File path: assets/icons/intro_img_1.png
  AssetGenImage get introImg1 =>
      const AssetGenImage('assets/icons/intro_img_1.png');

  /// File path: assets/icons/intro_img_2.png
  AssetGenImage get introImg2 =>
      const AssetGenImage('assets/icons/intro_img_2.png');

  /// File path: assets/icons/intro_img_3.png
  AssetGenImage get introImg3 =>
      const AssetGenImage('assets/icons/intro_img_3.png');

  /// File path: assets/icons/intro_img_33.png
  AssetGenImage get introImg33 =>
      const AssetGenImage('assets/icons/intro_img_33.png');

  /// File path: assets/icons/kaabah_icon.png
  AssetGenImage get kaabahIcon =>
      const AssetGenImage('assets/icons/kaabah_icon.png');

  /// File path: assets/icons/logo.png
  AssetGenImage get logo => const AssetGenImage('assets/icons/logo.png');

  /// File path: assets/icons/logo_label.png
  AssetGenImage get logoLabel =>
      const AssetGenImage('assets/icons/logo_label.png');

  /// File path: assets/icons/map_bg.png
  AssetGenImage get mapBg => const AssetGenImage('assets/icons/map_bg.png');

  /// File path: assets/icons/map_pin.png
  AssetGenImage get mapPin => const AssetGenImage('assets/icons/map_pin.png');

  /// File path: assets/icons/map_pin_2.png
  AssetGenImage get mapPin2 =>
      const AssetGenImage('assets/icons/map_pin_2.png');

  /// List of all assets
  List<AssetGenImage> get values => [
        icHajjPerson,
        introImg1,
        introImg2,
        introImg3,
        introImg33,
        kaabahIcon,
        logo,
        logoLabel,
        mapBg,
        mapPin,
        mapPin2
      ];
}

class ProjectAssets {
  ProjectAssets._();

  static const $AssetsIconsGen icons = $AssetsIconsGen();
}

class AssetGenImage {
  const AssetGenImage(this._assetName);

  final String _assetName;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.low,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
