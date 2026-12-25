import 'package:csv/csv.dart';
import './save_file_io.dart' if (dart.library.js_interop) 'save_file_web.dart';

Future<void> downloadCsv(String fileName, List<List<dynamic>> rows) {
  final safe = [
    for (final row in rows)
      [
        for (final cell in row)
          cell is String && cell.startsWith(RegExp(r'\s*[=+\-@]'))
              ? "'$cell"
              : cell,
      ],
  ];
  return saveTextFile(fileName, '\uFEFF${csv.encode(safe)}');
}
