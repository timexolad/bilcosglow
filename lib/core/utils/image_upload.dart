import 'dart:io';

import 'package:image_picker/image_picker.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:uuid/uuid.dart';

final supabase = Supabase.instance.client;

Future<String?> pickAndUploadImage() async {
  final picker = ImagePicker();
  final pickedFile = await picker.pickImage(source: ImageSource.gallery);

  if (pickedFile == null) return null;

  final file = File(pickedFile.path);
  final fileName = '${const Uuid().v4()}.jpg';
  try {
    await supabase.storage.from('services').upload(fileName, file);
    return supabase.storage.from('services').getPublicUrl(fileName);
  } catch (e) {
    print('Image upload error');
    return null;
  }
}
