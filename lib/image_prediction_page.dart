// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
//
// class ImagePredictionPage extends StatefulWidget {
//   const ImagePredictionPage({super.key});
//
//   @override
//   State<ImagePredictionPage> createState() => _ImagePredictionPageState();
// }
//
// class _ImagePredictionPageState extends State<ImagePredictionPage> {
//   File? _selectedImage;
//   String _result = "";
//   final ImagePicker _picker = ImagePicker();
//
//   Future<void> _pickImage() async {
//     try {
//       final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
//
//       if (image != null) {
//         setState(() {
//           _selectedImage = File(image.path);
//           _result = ""; // reset old result
//         });
//
//         await _analyzeImage(_selectedImage!);
//       }
//     } catch (e) {
//       setState(() {
//         _result = "Error picking image: $e";
//       });
//     }
//   }
//
//   Future<void> _analyzeImage(File image) async {
//     // TODO: Replace this with your ML model / API call
//     await Future.delayed(const Duration(seconds: 2));
//
//     // Dummy logic → replace with real prediction
//     setState(() {
//       _result = ;
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: const Text("Image Diabetes Prediction")),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               if (_selectedImage != null)
//                 ClipRRect(
//                   borderRadius: BorderRadius.circular(12),
//                   child: Image.file(
//                     _selectedImage!,
//                     height: 250,
//                     width: double.infinity,
//                     fit: BoxFit.cover,
//                   ),
//                 )
//               else
//                 Container(
//                   height: 250,
//                   width: double.infinity,
//                   decoration: BoxDecoration(
//                     border: Border.all(color: Colors.grey),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Center(
//                     child: Text("📷 No Image Selected"),
//                   ),
//                 ),
//               const SizedBox(height: 20),
//               ElevatedButton.icon(
//                 onPressed: _pickImage,
//                 icon: const Icon(Icons.image),
//                 label: const Text("Pick Image"),
//               ),
//               const SizedBox(height: 20),
//               Text(
//                 _result,
//                 textAlign: TextAlign.center,
//                 style: const TextStyle(
//                   fontSize: 18,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.blueAccent,
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
