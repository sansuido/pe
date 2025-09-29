import 'dart:ffi';
import 'dart:typed_data';
import '../../../sys/descriptor.dart';
import 'image_resource_node.dart';

class ImageResourceDataEntry extends ImageResourceNode {
  ImageResourceDataEntry(super.section);

  late int offsetToData;
  late int size;
  late int codePage;
  late int reserved;

  late int pointerToBinaryData;
  late Uint8List binaryData;

  void read(Descriptor desc, int offset) {
    desc.seek(section.header.pointerToRawData + offset);
    offsetToData = desc.r<Uint32>();
    size = desc.r<Uint32>();
    codePage = desc.r<Uint32>();
    reserved = desc.r<Uint32>();
    pointerToBinaryData =
        offsetToData +
        section.header.pointerToRawData -
        section.header.virtualAddress;
    desc.seek(pointerToBinaryData);
    binaryData = desc.r<Uint8List>(bytes: size);
  }

  void write(Descriptor desc, int offset) {
    desc
      ..seek(section.header.pointerToRawData + offset)
      ..w<Uint32>(offsetToData)
      ..w<Uint32>(size)
      ..w<Uint32>(codePage)
      ..w<Uint32>(reserved)
      ..seek(pointerToBinaryData)
      ..w(binaryData);
  }
}
