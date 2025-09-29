import 'dart:io';
import 'dart:typed_data';

class GenericsModel<T> {
  GenericsModel(this.type);
  final T type;
}

class Descriptor {
  static var debugOn = false;
  late File file;
  late List<int> _buffer;
  late int _position;
  String? _filename;

  void setReadString(String str) {
    _buffer = str.codeUnits;
    _position = 0;
  }

  void setReadFile(String filename) {
    final file = File(filename);
    _buffer = file.readAsBytesSync();
    _position = 0;
  }

  void setWriteFile(String filename) {
    _filename = filename;
    _buffer = <int>[];
    _position = 0;
  }

  List<int> _read(int bytes) {
    final result = _buffer.sublist(_position, _position + bytes);
    _position += bytes;
    return result;
  }

  void _write(List<int> list) {
    for (final item in list) {
      if (_position == _buffer.length) {
        _buffer.add(item);
        _position++;
      } else {
        if (_position >= _buffer.length) {
          _buffer += List<int>.filled(_position - _buffer.length + 1, 0);
        }
        _buffer[_position] = item;
        _position++;
      }
    }
  }

  int position() => _position;

  int search(int c) {
    var pos = _position;
    for (; pos < _buffer.length; pos++) {
      if (_buffer[pos] == c) {
        break;
      }
    }
    if (pos >= _buffer.length) {
      pos = -1;
    }
    return pos;
  }

  void seek(int position) {
    _position = position;
  }

  int length() => _buffer.length;

  dynamic r<T>({int bytes = 0}) {
    var bytes0 = bytes;
    final model = GenericsModel(T);
    final typeName = model.type.toString();
    if (bytes0 == 0) {
      switch (typeName) {
        case 'Uint8':
        case 'Int8':
          bytes0 = 1;
        case 'Uint16':
        case 'Int16':
          bytes0 = 2;
        case 'Uint32':
        case 'Int32':
        case 'Float':
          bytes0 = 4;
        case 'Uint64':
        case 'Int64':
          bytes0 = 8;
        default:
          break;
      }
    }
    final list = _read(bytes0);
    final byteData = Uint8List.fromList(list).buffer.asByteData();
    switch (typeName) {
      case 'Uint8List':
        return list;
      case 'ByteData':
        return byteData;
      case 'String':
        return String.fromCharCodes(Uint8List.fromList(list));
      case 'Int8':
        return byteData.getInt8(0);
      case 'Uint8':
        return byteData.getUint8(0);
      case 'Int16':
        return byteData.getInt16(0, Endian.little);
      case 'Uint16':
        return byteData.getUint16(0, Endian.little);
      case 'Int32':
        return byteData.getInt32(0, Endian.little);
      case 'Uint32':
        return byteData.getUint32(0, Endian.little);
      case 'Float':
        return byteData.getFloat32(0, Endian.little);
      case 'Int64':
        return byteData.getInt64(0, Endian.little);
      case 'Uint64':
        return byteData.getUint64(0, Endian.little);
    }
    return null;
  }

  void w<T>(dynamic value, {int bytes = 0}) {
    var bytes0 = bytes;
    var typename = T.toString();
    if (typename == 'dynamic') {
      typename = value.runtimeType.toString();
    }
    ByteData? byteData;
    Uint8List? list;
    switch (typename) {
      case 'ByteData':
        byteData = value;
    }
    if (bytes0 == 0) {
      switch (typename) {
        case 'String':
          value as String;
          bytes0 = value.length;
        case 'Uint8':
        case 'Int8':
          bytes0 = 1;
        case 'Uint16':
        case 'Int16':
          bytes0 = 2;
        case 'Uint32':
        case 'Int32':
        case 'Float':
          bytes0 = 4;
        case 'Uint64':
        case 'Int64':
          bytes0 = 8;
      }
    }
    byteData ??= ByteData(bytes0);
    switch (typename) {
      case 'Uint8List':
        list = value;
      case 'String':
        value as String;
        final codeUnits = value.codeUnits;
        list = Uint8List.fromList(codeUnits);
      case 'Uint8':
        byteData.setUint8(0, value);
      case 'Int8':
        byteData.setInt8(0, value);
      case 'Uint16':
        value as int;
        byteData.setUint16(0, value, Endian.little);
      case 'Int16':
        value as int;
        byteData.setInt16(0, value, Endian.little);
      case 'Uint32':
        value as int;
        byteData.setUint32(0, value, Endian.little);
      case 'Int32':
        value as int;
        byteData.setInt32(0, value, Endian.little);
      case 'Float':
        value as double;
        byteData.setFloat32(0, value, Endian.little);
      case 'Uint64':
        value as int;
        byteData.setUint64(0, value, Endian.little);
      case 'Int64':
        value as int;
        byteData.setInt64(0, value, Endian.little);
    }
    list ??= byteData.buffer.asUint8List();
    _write(list);
  }

  void close() {
    if (_filename != null) {
      final _ = File(_filename!)
        ..openSync(mode: FileMode.write)
        ..writeAsBytesSync(_buffer);
    }
  }

  void debug(String message, dynamic value, {int? index}) {
    if (debugOn) {
      if (index != null) {
        print('[${position()}]$message[$index] : $value');
      } else {
        print('[${position()}]$message : $value');
      }
    }
  }
}
