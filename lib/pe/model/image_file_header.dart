import 'dart:ffi';
import '../sys/descriptor.dart';

class ImageFileHeader {
  late int machine;
  late int numberOfSections;
  late int timeDateStamp;
  late int pointerToSymbolTable;
  late int numberOfSymbols;
  late int sizeOfOptionalHeader;
  late int characteristics;

  void read(Descriptor desc) {
    machine = desc.r<Uint16>();
    numberOfSections = desc.r<Uint16>();
    timeDateStamp = desc.r<Uint32>();
    pointerToSymbolTable = desc.r<Uint32>();
    numberOfSymbols = desc.r<Uint32>();
    sizeOfOptionalHeader = desc.r<Uint16>();
    characteristics = desc.r<Uint16>();
  }

  void write(Descriptor desc) {
    desc
      ..w<Uint16>(machine)
      ..w<Uint16>(numberOfSections)
      ..w<Uint32>(timeDateStamp)
      ..w<Uint32>(pointerToSymbolTable)
      ..w<Uint32>(numberOfSymbols)
      ..w<Uint16>(sizeOfOptionalHeader)
      ..w<Uint16>(characteristics);
  }
}
