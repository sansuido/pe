import 'dart:ffi';
import '../sys/descriptor.dart';

class ImageDataDirectory {
  late int virtualAddress;
  late int size;

  void read(Descriptor desc) {
    virtualAddress = desc.r<Uint32>();
    size = desc.r<Uint32>();
  }

  void write(Descriptor desc) {
    desc
      ..w<Uint32>(virtualAddress)
      ..w<Uint32>(size);
  }
}
