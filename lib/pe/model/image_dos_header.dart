import 'dart:ffi';
import 'dart:typed_data';
import '../sys/descriptor.dart';

class ImageDosHeader {
  late int magic;
  late int chip;
  late int cp;
  late int crlc;
  late int cpathdr;
  late int minalloc;
  late int maxalloc;
  late int ss;
  late int sp;
  late int csum;
  late int ip;
  late int cs;
  late int lfarlc;
  late int ovno;
  late List<int> res;
  late int oemid;
  late int ieminfo;
  late List<int> res2;
  late int lfanew;
  late Uint8List buffer;
  late Uint8List signature;

  void read(Descriptor desc) {
    magic = desc.r<Uint16>();
    chip = desc.r<Uint16>();
    cp = desc.r<Uint16>();
    crlc = desc.r<Uint16>();
    cpathdr = desc.r<Uint16>();
    minalloc = desc.r<Uint16>();
    maxalloc = desc.r<Uint16>();
    ss = desc.r<Uint16>();
    sp = desc.r<Uint16>();
    csum = desc.r<Uint16>();
    ip = desc.r<Uint16>();
    cs = desc.r<Uint16>();
    lfarlc = desc.r<Uint16>();
    ovno = desc.r<Uint16>();
    res = [];
    for (var i = 0; i < 4; i++) {
      res.add(desc.r<Uint16>());
    }
    oemid = desc.r<Uint16>();
    ieminfo = desc.r<Uint16>();
    res2 = [];
    for (var i = 0; i < 10; i++) {
      res2.add(desc.r<Uint16>());
    }
    lfanew = desc.r<Uint32>();
    buffer = desc.r<Uint8List>(bytes: lfanew - desc.position());
    signature = desc.r<Uint8List>(bytes: 4);
  }

  void write(Descriptor desc) {
    desc
      ..w<Uint16>(magic)
      ..w<Uint16>(chip)
      ..w<Uint16>(cp)
      ..w<Uint16>(crlc)
      ..w<Uint16>(cpathdr)
      ..w<Uint16>(minalloc)
      ..w<Uint16>(maxalloc)
      ..w<Uint16>(ss)
      ..w<Uint16>(sp)
      ..w<Uint16>(csum)
      ..w<Uint16>(ip)
      ..w<Uint16>(cs)
      ..w<Uint16>(lfarlc)
      ..w<Uint16>(ovno);
    for (var i = 0; i < res.length; i++) {
      desc.w<Uint16>(res[i]);
    }
    desc
      ..w<Uint16>(oemid)
      ..w<Uint16>(ieminfo);
    for (var i = 0; i < res2.length; i++) {
      desc.w<Uint16>(res2[i]);
    }
    desc
      ..w<Uint32>(lfanew)
      ..w<Uint8List>(buffer)
      ..w<Uint8List>(signature);
  }
}
