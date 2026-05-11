import 'package:file_picker/file_picker.dart';

class StorageService {
  static Future<List<String>> pickAudioFiles() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.audio,
      allowMultiple: true,
    );

    if (result != null) {
      return result.paths.whereType<String>().toList();
    }

    return [];
  }
}