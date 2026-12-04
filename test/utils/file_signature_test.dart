import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:fieldlog_mobile/utils/attachment_accepts.dart';
import 'package:fieldlog_mobile/utils/file_signature.dart';
import 'package:flutter_test/flutter_test.dart';

Uint8List _bytes(List<int> head) =>
    Uint8List.fromList([...head, ...List<int>.filled(64, 0)]);

Uint8List _ftyp(String brand) =>
    _bytes([0, 0, 0, 0x20, ...latin1.encode('ftyp'), ...latin1.encode(brand)]);

void main() {
  group('headMatchesKind image', () {
    test('accepts JPEG, PNG, WEBP and HEIC', () {
      expect(headMatchesKind(_bytes([0xFF, 0xD8, 0xFF, 0xE0]), AttachmentKind.image), isTrue);
      expect(
        headMatchesKind(
          _bytes([0x89, 0x50, 0x4E, 0x47, 0x0D, 0x0A, 0x1A, 0x0A]),
          AttachmentKind.image,
        ),
        isTrue,
      );
      expect(
        headMatchesKind(
          _bytes([...latin1.encode('RIFF'), 0xBA, 0x0C, 0x01, 0x00, ...latin1.encode('WEBPVP8 ')]),
          AttachmentKind.image,
        ),
        isTrue,
      );
      expect(headMatchesKind(_ftyp('heic'), AttachmentKind.image), isTrue);
      expect(headMatchesKind(_ftyp('heix'), AttachmentKind.image), isTrue);
    });

    test('rejects a program renamed to .jpg and HEIF brands the server rejects', () {
      expect(headMatchesKind(_bytes([0xCA, 0xFE, 0xBA, 0xBE]), AttachmentKind.image), isFalse);
      expect(headMatchesKind(_ftyp('mif1'), AttachmentKind.image), isFalse);
      expect(headMatchesKind(_ftyp('isom'), AttachmentKind.image), isFalse);
      expect(headMatchesKind(Uint8List(0), AttachmentKind.image), isFalse);
    });
  });

  group('headMatchesKind video', () {
    test('accepts MP4, MOV, 3GP and WEBM', () {
      for (final brand in ['isom', 'mp42', 'qt  ', '3gp4', 'M4V ', 'avc1']) {
        expect(headMatchesKind(_ftyp(brand), AttachmentKind.video), isTrue, reason: brand);
      }
      expect(
        headMatchesKind(_bytes([0, 0, 0, 0x08, ...latin1.encode('wide')]), AttachmentKind.video),
        isTrue,
      );
      expect(
        headMatchesKind(
          _bytes([0x1A, 0x45, 0xDF, 0xA3, 0x9F, 0x42, 0x82, 0x84, ...latin1.encode('webm')]),
          AttachmentKind.video,
        ),
        isTrue,
      );
    });

    test('rejects text, MP3, M4A and Matroska renamed to video', () {
      expect(headMatchesKind(_bytes(latin1.encode('This is a plain')), AttachmentKind.video), isFalse);
      expect(headMatchesKind(_bytes([0x49, 0x44, 0x33, 0x04]), AttachmentKind.video), isFalse);
      expect(headMatchesKind(_ftyp('M4A '), AttachmentKind.video), isFalse);
      expect(
        headMatchesKind(
          _bytes([0x1A, 0x45, 0xDF, 0xA3, 0x9F, 0x42, 0x82, 0x88, ...latin1.encode('matroska')]),
          AttachmentKind.video,
        ),
        isFalse,
      );
    });
  });

  group('headMatchesKind audio', () {
    test('accepts the audio formats the server accepts', () {
      final heads = <String, Uint8List>{
        'mp3 id3': _bytes(latin1.encode('ID3')),
        'mp3 frame': _bytes([0xFF, 0xFB, 0x50, 0xC0]),
        'aac adts': _bytes([0xFF, 0xF1, 0x50, 0x40]),
        'wav': _bytes([...latin1.encode('RIFF'), 0, 0, 0, 0, ...latin1.encode('WAVE')]),
        'ogg': _bytes(latin1.encode('OggS')),
        'flac': _bytes(latin1.encode('fLaC')),
        'webm': _bytes([0x1A, 0x45, 0xDF, 0xA3, 0x9F, 0x42, 0x82, 0x84, ...latin1.encode('webm')]),
        'm4a': _ftyp('M4A '),
        'mp4 audio': _ftyp('isom'),
      };
      heads.forEach((name, head) {
        expect(headMatchesKind(head, AttachmentKind.audio), isTrue, reason: name);
      });
    });

    test('rejects text, images, QuickTime and 3GP as audio', () {
      expect(headMatchesKind(_bytes(latin1.encode('This is a plain')), AttachmentKind.audio), isFalse);
      expect(headMatchesKind(_bytes([0xFF, 0xD8, 0xFF, 0xE0]), AttachmentKind.audio), isFalse);
      expect(headMatchesKind(_ftyp('qt  '), AttachmentKind.audio), isFalse);
      expect(headMatchesKind(_ftyp('3gp4'), AttachmentKind.audio), isFalse);
    });
  });

  test('fileMatchesKind reads the file head and handles missing files', () async {
    final dir = await Directory.systemTemp.createTemp('sig');
    addTearDown(() => dir.delete(recursive: true));
    final jpg = File('${dir.path}/a.jpg')..writeAsBytesSync([0xFF, 0xD8, 0xFF, 0xDB, 1, 2]);
    expect(await fileMatchesKind(jpg, AttachmentKind.image), isTrue);
    expect(await fileMatchesKind(File('${dir.path}/missing.jpg'), AttachmentKind.image), isFalse);
  });
}
