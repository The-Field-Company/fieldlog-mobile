import 'dart:async';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_svg/flutter_svg.dart';

typedef NetworkImagePlaceholderBuilder = Widget Function(BuildContext, String);
typedef NetworkImageErrorBuilder = Widget Function(BuildContext, String, Object?);

class NetworkImageView extends StatefulWidget {
  final String url;
  final BoxFit fit;
  final double? width;
  final NetworkImagePlaceholderBuilder placeholder;
  final NetworkImageErrorBuilder errorWidget;

  const NetworkImageView({
    super.key,
    required this.url,
    required this.fit,
    this.width,
    required this.placeholder,
    required this.errorWidget,
  });

  bool get _isSvg => url.toLowerCase().split('?').first.endsWith('.svg');

  @override
  State<NetworkImageView> createState() => _NetworkImageViewState();
}

class _NetworkImageViewState extends State<NetworkImageView> {
  Future<File>? _fileFuture;

  @override
  void initState() {
    super.initState();
    if (widget._isSvg) {
      _fileFuture = _loadSvg(widget.url);
    }
  }

  @override
  void didUpdateWidget(covariant NetworkImageView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget._isSvg && oldWidget.url != widget.url) {
      _fileFuture = _loadSvg(widget.url);
    }
  }

  static Future<File> _loadSvg(String url) async {
    final manager = DefaultCacheManager();
    final cached = await manager.getFileFromCache(url);
    if (cached == null) return manager.getSingleFile(url);
    if (cached.validTill.isBefore(DateTime.now())) {
      unawaited(manager.downloadFile(url).then((_) {}, onError: (_) {}));
    }
    return cached.file;
  }

  @override
  Widget build(BuildContext context) {
    if (!widget._isSvg) {
      return CachedNetworkImage(
        imageUrl: widget.url,
        width: widget.width,
        fit: widget.fit,
        placeholder: widget.placeholder,
        errorWidget: widget.errorWidget,
      );
    }
    return FutureBuilder<File>(
      future: _fileFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return widget.placeholder(context, widget.url);
        }
        if (snapshot.hasError || !snapshot.hasData) {
          return widget.errorWidget(context, widget.url, snapshot.error);
        }
        return SvgPicture.file(
          snapshot.data!,
          width: widget.width,
          fit: widget.fit,
        );
      },
    );
  }
}
