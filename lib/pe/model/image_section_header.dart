import 'dart:ffi';
import 'dart:typed_data';
import '../sys/descriptor.dart';
import 'section/section.dart';

class ImageSectionHeader {
  late Uint8List name;
  late int virtualSize;
  late int virtualAddress;
  late int sizeOfRawData;
  late int pointerToRawData;
  late int pointerToRelocations;
  late int pointerToLinenumbers;
  late int numberOfRelocations;
  late int numberOfLinenumbers;
  late int characteristics;
  late Section section;

  void read(Descriptor desc) {
    name = desc.r<Uint8List>(bytes: 8);
    virtualSize = desc.r<Uint32>();
    virtualAddress = desc.r<Uint32>();
    sizeOfRawData = desc.r<Uint32>();
    pointerToRawData = desc.r<Uint32>();
    pointerToRelocations = desc.r<Uint32>();
    pointerToLinenumbers = desc.r<Uint32>();
    numberOfRelocations = desc.r<Uint16>();
    numberOfLinenumbers = desc.r<Uint16>();
    characteristics = desc.r<Uint32>();
  }

  void readRawData(Descriptor desc) {
    section = Section.createFromHeader(this);
    section.read(desc);
  }

  void write(Descriptor desc) {
    desc
      ..w<Uint8List>(name)
      ..w<Uint32>(virtualSize)
      ..w<Uint32>(virtualAddress)
      ..w<Uint32>(sizeOfRawData)
      ..w<Uint32>(pointerToRawData)
      ..w<Uint32>(pointerToRelocations)
      ..w<Uint32>(pointerToLinenumbers)
      ..w<Uint16>(numberOfRelocations)
      ..w<Uint16>(numberOfLinenumbers)
      ..w<Uint32>(characteristics);
  }

  void writeRawData(Descriptor desc) {
    section.write(desc);
  }
}
