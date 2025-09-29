import 'dart:ffi';
import '../../../sys/descriptor.dart';
import 'image_resource_data_entry.dart';
import 'image_resource_directory.dart';
import 'image_resource_node.dart';

class ImageResourceDirectoryEntry extends ImageResourceNode {
  ImageResourceDirectoryEntry(super.section);

  late int word0;
  late int word1;
  late bool isString;
  late bool isDirectory;
  late int nameOffset;
  late int offsetToResource;

  ImageResourceNode? child;

  void read(Descriptor desc) {
    word0 = desc.r<Uint32>();
    word1 = desc.r<Uint32>();
    isString = word0 & 0x80000000 != 0;
    isDirectory = word1 & 0x80000000 != 0;
    nameOffset = word0 & ~0x80000000;
    offsetToResource = word1 & ~0x80000000;
    final position = desc.position();
    if (isDirectory) {
      child = ImageResourceDirectory(section)..read(desc, offsetToResource);
    } else {
      child = ImageResourceDataEntry(section)..read(desc, offsetToResource);
    }
    desc.seek(position);
  }

  void write(Descriptor desc) {
    desc
      ..w<Uint32>(word0)
      ..w<Uint32>(word1);
    final position = desc.position();
    if (child != null) {
      if (isDirectory) {
        final _ = child! as ImageResourceDirectory
          ..write(desc, offsetToResource);
      } else {
        final _ = child! as ImageResourceDataEntry
          ..write(desc, offsetToResource);
      }
    }
    desc.seek(position);
  }
}
