import 'model/image_dos_header.dart';
import 'model/image_file_header.dart';
import 'model/image_optional_header.dart';
import 'model/image_section_header.dart';
import 'sys/descriptor.dart';

class Data {
  late ImageDosHeader dos;
  late ImageFileHeader file;
  late ImageOptionalHeader optional;
  late List<ImageSectionHeader> sectionTables;

  void read(String filename) {
    final desc = Descriptor()..setReadFile(filename);
    // dos header
    dos = ImageDosHeader();
    dos.read(desc);
    // file header
    file = ImageFileHeader();
    file.read(desc);
    // optional header
    optional = ImageOptionalHeader();
    optional.read(desc, file.machine);
    // section header
    sectionTables = <ImageSectionHeader>[];
    for (var i = 0; i < file.numberOfSections; i++) {
      final sectionTable = ImageSectionHeader()..read(desc);
      sectionTables.add(sectionTable);
    }
    // section data
    for (final sectionTable in sectionTables) {
      sectionTable.readRawData(desc);
    }
    desc.close();
  }

  void write(String filename) {
    final desc = Descriptor()..setWriteFile(filename);
    // dos header
    dos.write(desc);
    // file header
    file.write(desc);
    // optional header
    optional.write(desc);
    // section header
    for (final sectionTable in sectionTables) {
      sectionTable.write(desc);
    }
    // section data
    for (final sectionTable in sectionTables) {
      sectionTable.writeRawData(desc);
    }
    desc.close();
  }
}
