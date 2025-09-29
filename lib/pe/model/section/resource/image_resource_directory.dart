import 'dart:ffi';
import '../../../sys/descriptor.dart';
import 'image_resource_directory_entry.dart';
import 'image_resource_node.dart';

class ImageResourceDirectory extends ImageResourceNode {
  ImageResourceDirectory(super.section);

  late int characteristics;
  late int timeDateStamp;
  late int majorVersion;
  late int minorVersion;
  late int numberOfNamedEntries;
  late int numberOfIdEntries;

  late List<ImageResourceDirectoryEntry> namedEntries;
  late List<ImageResourceDirectoryEntry> idEntries;

  void read(Descriptor desc, int offset) {
    desc.seek(section.header.pointerToRawData + offset);
    characteristics = desc.r<Uint32>();
    timeDateStamp = desc.r<Uint32>();
    majorVersion = desc.r<Uint16>();
    minorVersion = desc.r<Uint16>();
    numberOfNamedEntries = desc.r<Uint16>();
    numberOfIdEntries = desc.r<Uint16>();

    namedEntries = [];
    for (var num = 0; num < numberOfNamedEntries; num++) {
      final entry = ImageResourceDirectoryEntry(section)..read(desc);
      namedEntries.add(entry);
    }
    idEntries = [];
    for (var num = 0; num < numberOfIdEntries; num++) {
      final entry = ImageResourceDirectoryEntry(section)..read(desc);
      idEntries.add(entry);
    }
  }

  void write(Descriptor desc, int offset) {
    desc
      ..seek(section.header.pointerToRawData + offset)
      ..w<Uint32>(characteristics)
      ..w<Uint32>(timeDateStamp)
      ..w<Uint16>(majorVersion)
      ..w<Uint16>(minorVersion)
      ..w<Uint16>(numberOfNamedEntries)
      ..w<Uint16>(numberOfIdEntries);
    for (var num = 0; num < namedEntries.length; num++) {
      final _ = namedEntries[num]..write(desc);
    }
    for (var num = 0; num < idEntries.length; num++) {
      final _ = idEntries[num]..write(desc);
    }
  }
}
