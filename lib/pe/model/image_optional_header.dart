import 'dart:ffi';
import '../sys/descriptor.dart';
import 'image_data_directory.dart';

class ImageOptionalHeader {
  late int magic;
  late int majorLinkerVersion;
  late int minorLinkerVersion;
  late int sizeOfCode;
  late int sizeOfInitializedData;
  late int sizeOfUninitializedData;
  late int addressOfEntryPoint;
  late int baseOfCode;
  late int baseOfData;
  late int imageBase;
  late int sectionAlignment;
  late int fileAlignment;
  late int majorOperatingSystemVersion;
  late int minorOperatingSystemVersion;
  late int majorImageVersion;
  late int minorImageVersion;
  late int majorSubsystemVersion;
  late int minorSubsystemVersion;
  late int win32VersionValue;
  late int sizeOfImage;
  late int sizeOfHeaders;
  late int checkSum;
  late int subsystem;
  late int dllCharacteristics;
  late int sizeOfStackReserve;
  late int sizeOfStackCommit;
  late int sizeOfHeapReserve;
  late int sizeOfHeapCommit;
  late int loaderFlags;
  late int numberOfRvaAndSizes;

  late List<ImageDataDirectory> dataDirectory;

  void read(Descriptor desc, int machine) {
    magic = desc.r<Uint16>();
    majorLinkerVersion = desc.r<Uint8>();
    minorLinkerVersion = desc.r<Uint8>();
    sizeOfCode = desc.r<Uint32>();
    sizeOfInitializedData = desc.r<Uint32>();
    sizeOfUninitializedData = desc.r<Uint32>();
    addressOfEntryPoint = desc.r<Uint32>();
    baseOfCode = desc.r<Uint32>();
    baseOfData = desc.r<Uint32>();
    imageBase = desc.r<Uint32>();
    sectionAlignment = desc.r<Uint32>();
    fileAlignment = desc.r<Uint32>();
    majorOperatingSystemVersion = desc.r<Uint16>();
    minorOperatingSystemVersion = desc.r<Uint16>();
    majorImageVersion = desc.r<Uint16>();
    minorImageVersion = desc.r<Uint16>();
    majorSubsystemVersion = desc.r<Uint16>();
    minorSubsystemVersion = desc.r<Uint16>();
    win32VersionValue = desc.r<Uint32>();
    sizeOfImage = desc.r<Uint32>();
    sizeOfHeaders = desc.r<Uint32>();
    checkSum = desc.r<Uint32>();
    subsystem = desc.r<Uint16>();
    dllCharacteristics = desc.r<Uint16>();
    sizeOfStackReserve = desc.r<Uint32>();
    sizeOfStackCommit = desc.r<Uint32>();
    sizeOfHeapReserve = desc.r<Uint32>();
    sizeOfHeapCommit = desc.r<Uint32>();
    loaderFlags = desc.r<Uint32>();
    numberOfRvaAndSizes = desc.r<Uint32>();
    dataDirectory = <ImageDataDirectory>[];
    var dataDirectoryEntries = 16;
    if (machine != 332) {
      // 64bit
      dataDirectoryEntries = 18;
    }
    for (var i = 0; i < dataDirectoryEntries; i++) {
      final data = ImageDataDirectory()..read(desc);
      dataDirectory.add(data);
    }
  }

  void write(Descriptor desc) {
    desc
      ..w<Uint16>(magic)
      ..w<Uint8>(majorLinkerVersion)
      ..w<Uint8>(minorLinkerVersion)
      ..w<Uint32>(sizeOfCode)
      ..w<Uint32>(sizeOfInitializedData)
      ..w<Uint32>(sizeOfUninitializedData)
      ..w<Uint32>(addressOfEntryPoint)
      ..w<Uint32>(baseOfCode)
      ..w<Uint32>(baseOfData)
      ..w<Uint32>(imageBase)
      ..w<Uint32>(sectionAlignment)
      ..w<Uint32>(fileAlignment)
      ..w<Uint16>(majorOperatingSystemVersion)
      ..w<Uint16>(minorOperatingSystemVersion)
      ..w<Uint16>(majorImageVersion)
      ..w<Uint16>(minorImageVersion)
      ..w<Uint16>(majorSubsystemVersion)
      ..w<Uint16>(minorSubsystemVersion)
      ..w<Uint32>(win32VersionValue)
      ..w<Uint32>(sizeOfImage)
      ..w<Uint32>(sizeOfHeaders)
      ..w<Uint32>(checkSum)
      ..w<Uint16>(subsystem)
      ..w<Uint16>(dllCharacteristics)
      ..w<Uint32>(sizeOfStackReserve)
      ..w<Uint32>(sizeOfStackCommit)
      ..w<Uint32>(sizeOfHeapReserve)
      ..w<Uint32>(sizeOfHeapCommit)
      ..w<Uint32>(loaderFlags)
      ..w<Uint32>(numberOfRvaAndSizes);
    for (final data in dataDirectory) {
      data.write(desc);
    }
  }
}
