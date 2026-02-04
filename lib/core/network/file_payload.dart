import 'dart:convert';
import 'dart:typed_data';

import 'package:equatable/equatable.dart';

// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
class FilePayload extends Equatable{
  final String filePath;
  final String? fileName;
  final Uint8List? fileBytes;
  final String? mimeType;

  @override
  List<Object?> get props => [filePath, fileName, fileBytes, mimeType];
  // -----------------------------------------------------
  const FilePayload({
    required this.filePath,
    this.fileName,
    this.fileBytes,
    this.mimeType,
  });
  // -----------------------------------------------------
  Map<String, dynamic> toMap() {
    String? fileBytesStr;
    if (fileBytes != null) {
      fileBytesStr = base64Encode(fileBytes!);
    }

    final data = {
      'filePath': filePath,
      if (fileName != null)     'fileName': fileName,
      'fileBytes': ? fileBytesStr,
      if (mimeType != null)     'mimeType': mimeType,
    };

    return data;
  }
  // -----------------------------------------------------
  factory FilePayload.fromMap(Map<String, dynamic> map) {
    Uint8List? fileBytes;
    if (map['fileBytes'] != null) {
      fileBytes = base64Decode(map['fileBytes']);
    }

    return FilePayload(
      filePath: map['filePath'] ?? '',
      fileName: map['fileName'],
      mimeType: map['mimeType'],
      fileBytes: fileBytes,
    );
  }
  // -----------------------------------------------------
  String toJson() => json.encode(toMap());
  // -----------------------------------------------------
  factory FilePayload.fromJson(String source) => FilePayload.fromMap(json.decode(source));
  // -----------------------------------------------------
}
// ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~