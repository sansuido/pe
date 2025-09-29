import 'dart:typed_data';
import '../../sys/descriptor.dart';
import 'section.dart';

class SectionUnknown extends Section {
  SectionUnknown(super.header);

  late Uint8List rawData;

  @override
  void read(Descriptor desc) {
    desc.seek(header.pointerToRawData);
    rawData = desc.r<Uint8List>(bytes: header.sizeOfRawData);
  }

  @override
  void write(Descriptor desc) {
    desc
      ..seek(header.pointerToRawData)
      ..w<Uint8List>(rawData);
  }
}
