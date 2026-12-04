import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'attachment_accepts.dart';

const int _headLength = 64;

const Set<String> _heicBrands = {'heic', 'heix'};

const Set<String> _videoBrands = {
  'isom',
  'iso2',
  'iso3',
  'iso4',
  'iso5',
  'iso6',
  'iso8',
  'isml',
  'mp41',
  'mp42',
  'mmp4',
  'avc1',
  'dash',
  'XAVC',
  'qt  ',
  'M4V ',
  'M4P ',
  'F4V ',
};

const Set<String> _quickTimeAtoms = {'moov', 'mdat', 'wide'};

const Set<String> _audioBrands = {'M4A ', 'M4B ', 'MSNV'};

Future<Uint8List> readFileHead(File file) async {
  final raf = await file.open();
  try {
    return await raf.read(_headLength);
  } finally {
    await raf.close();
  }
}

String _ascii(Uint8List bytes, int start, int end) {
  if (bytes.length < end) return '';
  return latin1.decode(bytes.sublist(start, end));
}

bool _startsWith(Uint8List bytes, List<int> prefix) {
  if (bytes.length < prefix.length) return false;
  for (var i = 0; i < prefix.length; i++) {
    if (bytes[i] != prefix[i]) return false;
  }
  return true;
}

String _ftypBrand(Uint8List head) {
  if (_ascii(head, 4, 8) != 'ftyp') return '';
  return _ascii(head, 8, 12);
}

bool _isVideoBrand(String brand) =>
    _videoBrands.contains(brand) ||
    brand.startsWith('3gp') ||
    brand.startsWith('3g2') ||
    brand.startsWith('3ge') ||
    brand.startsWith('3gg');

bool headMatchesKind(Uint8List head, AttachmentKind kind) {
  switch (kind) {
    case AttachmentKind.image:
      if (_startsWith(head, const [0xFF, 0xD8, 0xFF])) return true;
      if (_startsWith(head, const [0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A])) {
        return true;
      }
      if (_ascii(head, 0, 4) == 'RIFF' && _ascii(head, 8, 12) == 'WEBP') {
        return true;
      }
      return _heicBrands.contains(_ftypBrand(head));
    case AttachmentKind.video:
      if (_startsWith(head, const [0x1A, 0x45, 0xDF, 0xA3])) {
        return latin1.decode(head).contains('webm');
      }
      if (_isVideoBrand(_ftypBrand(head))) return true;
      return _quickTimeAtoms.contains(_ascii(head, 4, 8));
    case AttachmentKind.audio:
      if (_ascii(head, 0, 3) == 'ID3') return true;
      if (head.length >= 2 && head[0] == 0xFF && (head[1] & 0xE0) == 0xE0) {
        return true;
      }
      if (_ascii(head, 0, 4) == 'RIFF' && _ascii(head, 8, 12) == 'WAVE') {
        return true;
      }
      if (_ascii(head, 0, 4) == 'OggS' || _ascii(head, 0, 4) == 'fLaC') {
        return true;
      }
      if (_startsWith(head, const [0x1A, 0x45, 0xDF, 0xA3])) {
        return latin1.decode(head).contains('webm');
      }
      final brand = _ftypBrand(head);
      return _audioBrands.contains(brand) ||
          (_videoBrands.contains(brand) && brand != 'qt  ');
  }
}

Future<bool> fileMatchesKind(File file, AttachmentKind kind) async {
  try {
    return headMatchesKind(await readFileHead(file), kind);
  } on FileSystemException {
    return false;
  }
}
