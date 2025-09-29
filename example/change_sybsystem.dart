import 'dart:io';
import 'package:pe/pe.dart' as pe;

void main(List<String> arguments) {
  var inFile = '';
  var outFile = '';
  if (arguments.length >= 2) {
    if (FileSystemEntity.isFileSync(arguments[0])) {
      inFile = arguments[0];
    }
    outFile = arguments[1];
  }
  if (inFile.isNotEmpty && outFile.isNotEmpty) {
    final data = pe.Data()..read(inFile);
    data.optional.subsystem = 2;
    data.write(outFile);
  }
}
