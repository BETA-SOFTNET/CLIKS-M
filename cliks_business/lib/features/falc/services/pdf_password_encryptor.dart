import 'dart:convert';
import 'dart:math';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';

/// Encrypts generated PDF bytes locally using the PDF Standard Security Handler
/// (Revision 3, RC4-128) so any standard PDF viewer prompts for [userPassword].
class PdfPasswordEncryptor {
  const PdfPasswordEncryptor._();

  static const List<int> _padding = <int>[
    0x28, 0xBF, 0x4E, 0x5E, 0x4E, 0x75, 0x8A, 0x41,
    0x64, 0x00, 0x4E, 0x56, 0xFF, 0xFA, 0x01, 0x08,
    0x2E, 0x2E, 0x00, 0xB6, 0xD0, 0x68, 0x3E, 0x80,
    0x2F, 0x0C, 0xA9, 0xFE, 0x64, 0x53, 0x69, 0x7A,
  ];

  static Uint8List encrypt({
    required Uint8List bytes,
    required String userPassword,
    String? ownerPassword,
  }) {
    final docId = _randomBytes(16);
    final paddedUser = _padPassword(userPassword);
    final effectiveOwner =
        (ownerPassword != null && ownerPassword.isNotEmpty)
            ? ownerPassword
            : '${userPassword}_owner';
    final paddedOwner = _padPassword(effectiveOwner);

    // Algorithm 3 (Revision 3): Compute /O entry.
    var oDigest = md5.convert(paddedOwner).bytes;
    for (var i = 0; i < 50; i++) {
      oDigest = md5.convert(oDigest).bytes;
    }
    var oValue = _rc4(oDigest.sublist(0, 16), paddedUser);
    for (var i = 1; i <= 19; i++) {
      final iterKey = [for (final b in oDigest.sublist(0, 16)) b ^ i];
      oValue = _rc4(iterKey, oValue);
    }

    // Algorithm 2 (Revision 3): Compute 128-bit file encryption key.
    // /P = -4 (0xFFFFFFFC in 32-bit little-endian: allow print & copy/access).
    final keyInput = <int>[
      ...paddedUser,
      ...oValue,
      0xFC, 0xFF, 0xFF, 0xFF,
      ...docId,
    ];
    var keyDigest = md5.convert(keyInput).bytes;
    for (var i = 0; i < 50; i++) {
      keyDigest = md5.convert(keyDigest.sublist(0, 16)).bytes;
    }
    final fileKey = keyDigest.sublist(0, 16);

    // Algorithm 5 (Revision 3): Compute /U entry.
    final uDigest = md5.convert(<int>[..._padding, ...docId]).bytes;
    var uValue = _rc4(fileKey, Uint8List.fromList(uDigest));
    for (var i = 1; i <= 19; i++) {
      final iterKey = [for (final b in fileKey) b ^ i];
      uValue = _rc4(iterKey, uValue);
    }
    final fullU = Uint8List.fromList(<int>[...uValue, ..._randomBytes(16)]);

    final parsed = _parsePdf(bytes);
    if (parsed == null) {
      throw StateError('Unable to parse PDF structure for encryption.');
    }

    final out = BytesBuilder(copy: false);
    out.add(parsed.header);

    final offsets = <int, int>{};
    var maxObjNum = 0;

    for (final obj in parsed.objects) {
      if (obj.objNum > maxObjNum) maxObjNum = obj.objNum;
      offsets[obj.objNum] = out.length;

      final objKey = _objectKey(fileKey, obj.objNum, obj.genNum);
      final encryptedBody = _encryptObjectBody(obj.body, objKey);

      out.add(ascii.encode('${obj.objNum} ${obj.genNum} obj\n'));
      out.add(encryptedBody);
      out.add(ascii.encode('\nendobj\n'));
    }

    final encryptObjNum = maxObjNum + 1;
    offsets[encryptObjNum] = out.length;
    final encryptDict =
        '$encryptObjNum 0 obj\n'
        '<< /Filter /Standard /V 2 /R 3 /Length 128 /P -4 '
        '/O <${_toHex(oValue)}> /U <${_toHex(fullU)}> >>\n'
        'endobj\n';
    out.add(ascii.encode(encryptDict));

    final xrefOffset = out.length;
    final totalEntries = encryptObjNum + 1;
    out.add(ascii.encode('xref\n0 $totalEntries\n'));
    out.add(ascii.encode('0000000000 65535 f \n'));
    for (var i = 1; i < totalEntries; i++) {
      final off = offsets[i];
      if (off != null) {
        out.add(ascii.encode('${off.toString().padLeft(10, '0')} 00000 n \n'));
      } else {
        out.add(ascii.encode('0000000000 00000 f \n'));
      }
    }

    final docIdHex = _toHex(docId);
    final infoEntry = parsed.infoRef != null ? '/Info ${parsed.infoRef} ' : '';
    final trailer =
        'trailer\n'
        '<< /Size $totalEntries /Root ${parsed.rootRef} $infoEntry'
        '/Encrypt $encryptObjNum 0 R /ID [<$docIdHex> <$docIdHex>] >>\n'
        'startxref\n'
        '$xrefOffset\n'
        '%%EOF\n';
    out.add(ascii.encode(trailer));

    return out.toBytes();
  }

  static Uint8List _padPassword(String password) {
    final encoded = utf8.encode(password);
    final out = Uint8List(32);
    final copyLen = encoded.length < 32 ? encoded.length : 32;
    out.setRange(0, copyLen, encoded);
    for (var i = copyLen; i < 32; i++) {
      out[i] = _padding[i - copyLen];
    }
    return out;
  }

  static Uint8List _randomBytes(int length) {
    final rng = Random.secure();
    return Uint8List.fromList(
      List<int>.generate(length, (_) => rng.nextInt(256)),
    );
  }

  static List<int> _objectKey(List<int> fileKey, int objNum, int genNum) {
    final input = <int>[
      ...fileKey,
      objNum & 0xFF,
      (objNum >> 8) & 0xFF,
      (objNum >> 16) & 0xFF,
      genNum & 0xFF,
      (genNum >> 8) & 0xFF,
    ];
    return md5.convert(input).bytes.sublist(0, 16);
  }

  static Uint8List _rc4(List<int> key, List<int> data) {
    final s = List<int>.generate(256, (i) => i);
    var j = 0;
    for (var i = 0; i < 256; i++) {
      j = (j + s[i] + key[i % key.length]) & 0xFF;
      final tmp = s[i];
      s[i] = s[j];
      s[j] = tmp;
    }

    final out = Uint8List(data.length);
    var i = 0;
    j = 0;
    for (var k = 0; k < data.length; k++) {
      i = (i + 1) & 0xFF;
      j = (j + s[i]) & 0xFF;
      final tmp = s[i];
      s[i] = s[j];
      s[j] = tmp;
      out[k] = data[k] ^ s[(s[i] + s[j]) & 0xFF];
    }
    return out;
  }

  static String _toHex(List<int> bytes) {
    final sb = StringBuffer();
    for (final b in bytes) {
      sb.write(b.toRadixString(16).padLeft(2, '0'));
    }
    return sb.toString();
  }

  static _ParsedPdf? _parsePdf(Uint8List bytes) {
    final text = latin1.decode(bytes, allowInvalid: true);
    final trailerIdx = text.lastIndexOf('trailer');
    if (trailerIdx < 0) return null;

    final trailerSlice = text.substring(trailerIdx);
    final rootMatch = RegExp(r'/Root\s+(\d+\s+\d+\s+R)').firstMatch(trailerSlice);
    if (rootMatch == null) return null;
    final rootRef = rootMatch.group(1)!;
    final infoMatch = RegExp(r'/Info\s+(\d+\s+\d+\s+R)').firstMatch(trailerSlice);
    final infoRef = infoMatch?.group(1);

    final objStartRegex = RegExp(r'(?:^|[\r\n])(\d+)\s+(\d+)\s+obj\b');
    final firstMatch = objStartRegex.firstMatch(text);
    if (firstMatch == null) return null;

    final headerEnd = firstMatch.start == 0 ? 0 : firstMatch.start + 1;
    final header = bytes.sublist(0, headerEnd);

    final objects = <_PdfObject>[];
    var cursor = headerEnd;

    while (cursor < bytes.length) {
      final match = objStartRegex.matchAsPrefix(text, cursor) ??
          objStartRegex.firstMatch(text.substring(cursor));
      if (match == null) break;

      final matchStart = cursor == 0 || objStartRegex.matchAsPrefix(text, cursor) != null
          ? match.start
          : cursor + match.start;
      final matchEnd = cursor == 0 || objStartRegex.matchAsPrefix(text, cursor) != null
          ? match.end
          : cursor + match.end;

      if (matchStart >= trailerIdx) break;

      final objNum = int.parse(match.group(1)!);
      final genNum = int.parse(match.group(2)!);
      var pos = matchEnd;
      while (pos < bytes.length &&
          (bytes[pos] == 0x20 || bytes[pos] == 0x09 || bytes[pos] == 0x0D || bytes[pos] == 0x0A)) {
        pos++;
      }

      final bodyStart = pos;
      final endObjPos = _findEndObj(bytes, text, pos);
      if (endObjPos < 0) break;

      var bodyEnd = endObjPos;
      while (bodyEnd > bodyStart &&
          (bytes[bodyEnd - 1] == 0x20 ||
              bytes[bodyEnd - 1] == 0x09 ||
              bytes[bodyEnd - 1] == 0x0D ||
              bytes[bodyEnd - 1] == 0x0A)) {
        bodyEnd--;
      }

      objects.add(
        _PdfObject(
          objNum: objNum,
          genNum: genNum,
          body: bytes.sublist(bodyStart, bodyEnd),
        ),
      );
      cursor = endObjPos + 6;
    }

    return _ParsedPdf(
      header: header,
      objects: objects,
      rootRef: rootRef,
      infoRef: infoRef,
    );
  }

  static int _findEndObj(Uint8List bytes, String text, int start) {
    var i = start;
    while (i < bytes.length) {
      final b = bytes[i];
      if (b == 0x28) {
        // '(' literal string
        i = _skipLiteralString(bytes, i);
      } else if (b == 0x3C) {
        if (i + 1 < bytes.length && bytes[i + 1] == 0x3C) {
          i += 2;
        } else {
          i = _skipHexString(bytes, i);
        }
      } else if (b == 0x25) {
        // '%' comment
        while (i < bytes.length && bytes[i] != 0x0A && bytes[i] != 0x0D) {
          i++;
        }
      } else if (b == 0x73 && text.startsWith('stream', i)) {
        final streamEnd = _skipStream(bytes, text, start, i);
        if (streamEnd < 0) return -1;
        i = streamEnd;
      } else if (b == 0x65 && text.startsWith('endobj', i)) {
        final prevOk = i == 0 || _isDelimiterOrSpace(bytes[i - 1]);
        final nextIdx = i + 6;
        final nextOk = nextIdx >= bytes.length || _isDelimiterOrSpace(bytes[nextIdx]);
        if (prevOk && nextOk) {
          return i;
        }
        i++;
      } else {
        i++;
      }
    }
    return -1;
  }

  static int _skipStream(Uint8List bytes, String text, int objStart, int streamKwPos) {
    var dataStart = streamKwPos + 6;
    if (dataStart < bytes.length && bytes[dataStart] == 0x0D) dataStart++;
    if (dataStart < bytes.length && bytes[dataStart] == 0x0A) dataStart++;

    final dictSlice = text.substring(objStart, streamKwPos);
    final lenMatch = RegExp(r'/Length\s+(\d+)(?!\s+\d+\s+R)').firstMatch(dictSlice);
    if (lenMatch != null) {
      final length = int.parse(lenMatch.group(1)!);
      final afterData = dataStart + length;
      final endStreamIdx = text.indexOf('endstream', afterData);
      if (endStreamIdx >= 0) return endStreamIdx + 9;
    }
    final fallback = text.indexOf('endstream', dataStart);
    return fallback >= 0 ? fallback + 9 : -1;
  }

  static Uint8List _encryptObjectBody(Uint8List body, List<int> objKey) {
    final text = latin1.decode(body, allowInvalid: true);
    final out = BytesBuilder(copy: false);
    var i = 0;

    while (i < body.length) {
      final b = body[i];
      if (b == 0x28) {
        // '(' literal string
        final end = _skipLiteralString(body, i);
        final decoded = _decodeLiteralString(body, i + 1, end - 1);
        final enc = _rc4(objKey, decoded);
        out.add(ascii.encode('<${_toHex(enc)}>'));
        i = end;
      } else if (b == 0x3C) {
        if (i + 1 < body.length && body[i + 1] == 0x3C) {
          out.addByte(b);
          out.addByte(body[i + 1]);
          i += 2;
        } else {
          final end = _skipHexString(body, i);
          final hexStr = latin1
              .decode(body.sublist(i + 1, end - 1))
              .replaceAll(RegExp(r'\s+'), '');
          final decoded = _decodeHex(hexStr);
          final enc = _rc4(objKey, decoded);
          out.add(ascii.encode('<${_toHex(enc)}>'));
          i = end;
        }
      } else if (b == 0x25) {
        final start = i;
        while (i < body.length && body[i] != 0x0A && body[i] != 0x0D) {
          i++;
        }
        out.add(body.sublist(start, i));
      } else if (b == 0x73 && text.startsWith('stream', i)) {
        var dataStart = i + 6;
        if (dataStart < body.length && body[dataStart] == 0x0D) dataStart++;
        if (dataStart < body.length && body[dataStart] == 0x0A) dataStart++;

        final dictSlice = text.substring(0, i);
        final lenMatch =
            RegExp(r'/Length\s+(\d+)(?!\s+\d+\s+R)').firstMatch(dictSlice);
        int dataEnd;
        int afterEndStream;

        if (lenMatch != null) {
          final length = int.parse(lenMatch.group(1)!);
          dataEnd = dataStart + length;
          final endStreamIdx = text.indexOf('endstream', dataEnd);
          afterEndStream = endStreamIdx >= 0 ? endStreamIdx + 9 : body.length;
        } else {
          final endStreamIdx = text.indexOf('endstream', dataStart);
          if (endStreamIdx < 0) {
            out.add(body.sublist(i));
            break;
          }
          dataEnd = endStreamIdx;
          if (dataEnd > dataStart && body[dataEnd - 1] == 0x0A) dataEnd--;
          if (dataEnd > dataStart && body[dataEnd - 1] == 0x0D) dataEnd--;
          afterEndStream = endStreamIdx + 9;
        }

        out.add(body.sublist(i, dataStart));
        final encStream = _rc4(objKey, body.sublist(dataStart, dataEnd));
        out.add(encStream);
        out.add(body.sublist(dataEnd, afterEndStream));
        i = afterEndStream;
      } else {
        out.addByte(b);
        i++;
      }
    }

    return out.toBytes();
  }

  static int _skipLiteralString(Uint8List bytes, int start) {
    var depth = 0;
    var i = start;
    while (i < bytes.length) {
      final b = bytes[i];
      if (b == 0x5C) {
        i += 2;
        continue;
      }
      if (b == 0x28) {
        depth++;
      } else if (b == 0x29) {
        depth--;
        if (depth == 0) return i + 1;
      }
      i++;
    }
    return bytes.length;
  }

  static int _skipHexString(Uint8List bytes, int start) {
    var i = start + 1;
    while (i < bytes.length) {
      if (bytes[i] == 0x3E) return i + 1;
      i++;
    }
    return bytes.length;
  }

  static Uint8List _decodeLiteralString(Uint8List bytes, int start, int end) {
    final out = <int>[];
    var i = start;
    while (i < end) {
      final b = bytes[i];
      if (b == 0x5C && i + 1 < end) {
        final next = bytes[i + 1];
        switch (next) {
          case 0x6E: // n
            out.add(0x0A);
            i += 2;
            break;
          case 0x72: // r
            out.add(0x0D);
            i += 2;
            break;
          case 0x74: // t
            out.add(0x09);
            i += 2;
            break;
          case 0x62: // b
            out.add(0x08);
            i += 2;
            break;
          case 0x66: // f
            out.add(0x0C);
            i += 2;
            break;
          case 0x0D:
            i += 2;
            if (i < end && bytes[i] == 0x0A) i++;
            break;
          case 0x0A:
            i += 2;
            break;
          default:
            if (next >= 0x30 && next <= 0x37) {
              var oct = next - 0x30;
              var consumed = 2;
              for (var k = 0; k < 2 && i + consumed < end; k++) {
                final d = bytes[i + consumed];
                if (d >= 0x30 && d <= 0x37) {
                  oct = (oct << 3) | (d - 0x30);
                  consumed++;
                } else {
                  break;
                }
              }
              out.add(oct & 0xFF);
              i += consumed;
            } else {
              out.add(next);
              i += 2;
            }
        }
      } else {
        out.add(b);
        i++;
      }
    }
    return Uint8List.fromList(out);
  }

  static Uint8List _decodeHex(String hex) {
    final padded = hex.length.isOdd ? '${hex}0' : hex;
    final out = Uint8List(padded.length ~/ 2);
    for (var i = 0; i < out.length; i++) {
      out[i] = int.parse(padded.substring(i * 2, i * 2 + 2), radix: 16);
    }
    return out;
  }

  static bool _isDelimiterOrSpace(int b) {
    return b == 0x20 ||
        b == 0x09 ||
        b == 0x0D ||
        b == 0x0A ||
        b == 0x00 ||
        b == 0x0C ||
        b == 0x3C ||
        b == 0x3E ||
        b == 0x5B ||
        b == 0x5D ||
        b == 0x28 ||
        b == 0x29 ||
        b == 0x2F;
  }
}

class _ParsedPdf {
  final Uint8List header;
  final List<_PdfObject> objects;
  final String rootRef;
  final String? infoRef;

  const _ParsedPdf({
    required this.header,
    required this.objects,
    required this.rootRef,
    this.infoRef,
  });
}

class _PdfObject {
  final int objNum;
  final int genNum;
  final Uint8List body;

  const _PdfObject({
    required this.objNum,
    required this.genNum,
    required this.body,
  });
}
