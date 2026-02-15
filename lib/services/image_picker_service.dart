import 'package:image_picker/image_picker.dart';

Future<XFile> pickImage() async {
  final image = await ImagePicker().pickImage(source: ImageSource.gallery);
  return image!;
}
