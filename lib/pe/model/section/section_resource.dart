import 'dart:typed_data';
import '../../sys/descriptor.dart';
import 'resource/image_resource_directory.dart';
import 'section.dart';

class SectionResource extends Section {
  SectionResource(super.header);

  late ImageResourceDirectory directory;
  late Uint8List rawData;

  @override
  void read(Descriptor desc) {
    directory = ImageResourceDirectory(this);
    directory.read(desc, 0);
  }

  @override
  void write(Descriptor desc) {
    directory.write(desc, 0);
  }
}
