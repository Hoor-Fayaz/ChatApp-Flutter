// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class UploadPhotoScreen extends StatefulWidget {
//   final User user;
//   const UploadPhotoScreen({super.key, required this.user});

//   @override
//   State<UploadPhotoScreen> createState() => _UploadPhotoScreenState();
// }

// class _UploadPhotoScreenState extends State<UploadPhotoScreen> {
//   String? _base64Image;
//   bool _isLoading = false;
//   bool _isFetchingPhoto = true;
//   String? _existingPhoto;

//   @override
//   void initState() {
//     super.initState();
//     _loadExistingPhoto();
//   }

//   Future<void> _loadExistingPhoto() async {
//     try {
//       final doc = await FirebaseFirestore.instance.collection('users').doc(widget.user.uid).get();
//       setState(() {
//         _existingPhoto = doc.data()?['photo'];
//         _isFetchingPhoto = false;
//       });
//     } catch (e) {
//       setState(() => _isFetchingPhoto = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error loading photo: $e')),
//       );
//     }
//   }

//   Future<void> _pickImage() async {
//     try {
//       final picker = ImagePicker();
//       final pickedFile = await picker.pickImage(source: ImageSource.gallery);
//       if (pickedFile != null) {
//         final bytes = await File(pickedFile.path).readAsBytes();
//         setState(() {
//           _base64Image = base64Encode(bytes);
//         });
//       }
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error picking image: $e')),
//       );
//     }
//   }

//   Future<void> _uploadPhoto() async {
//     if (_base64Image == null) return;
//     setState(() => _isLoading = true);
//     try {
//       await FirebaseFirestore.instance
//           .collection('users')
//           .doc(widget.user.uid)
//           .set({'photo': _base64Image}, SetOptions(merge: true));
//       Navigator.pushReplacementNamed(context, '/home');
//     } catch (e) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text('Error uploading photo: $e')),
//       );
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     final imageWidget = _base64Image != null
//         ? Image.memory(base64Decode(_base64Image!), height: 200)
//         : _existingPhoto != null
//             ? Image.memory(base64Decode(_existingPhoto!), height: 200)
//             : const Icon(Icons.account_circle, size: 200, color: Colors.grey);

//     return Scaffold(
//       appBar: AppBar(title: const Text('Upload Photo')),
//       body: Center(
//         child: Padding(
//           padding: const EdgeInsets.all(24),
//           child: _isFetchingPhoto
//               ? const CircularProgressIndicator()
//               : Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     imageWidget,
//                     const SizedBox(height: 20),
//                     ElevatedButton.icon(
//                       onPressed: _isLoading ? null : _pickImage,
//                       icon: const Icon(Icons.photo),
//                       label: const Text('Pick Image'),
//                     ),
//                     const SizedBox(height: 20),
//                     ElevatedButton(
//                       onPressed: (_base64Image != null && !_isLoading) ? _uploadPhoto : null,
//                       child: _isLoading
//                           ? const CircularProgressIndicator()
//                           : const Text('Upload & Continue'),
//                     ),
//                     if (_existingPhoto != null)
//                       TextButton(
//                         onPressed: () {
//                           Navigator.pushReplacementNamed(context, '/home');
//                         },
//                         child: const Text('Skip'),
//                       ),
//                   ],
//                 ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class UploadPhotoScreen extends StatefulWidget {
  final User user;

  const UploadPhotoScreen({super.key, required this.user});

  @override
  State<UploadPhotoScreen> createState() => _UploadPhotoScreenState();
}

class _UploadPhotoScreenState extends State<UploadPhotoScreen> {
  String? _base64Image;
  bool _isLoading = false;
  bool _isFetchingPhoto = true;
  String? _existingPhoto;

  @override
  void initState() {
    super.initState();
    _loadExistingPhoto();
  }

  Future<void> _loadExistingPhoto() async {
    try {
      final doc = await FirebaseFirestore.instance.collection('users').doc(widget.user.uid).get();
      setState(() {
        _existingPhoto = doc.data()?['photo'];
        _isFetchingPhoto = false;
      });
    } catch (e) {
      setState(() => _isFetchingPhoto = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error loading photo: $e')),
      );
    }
  }

  Future<void> _pickImage() async {
    try {
      final picker = ImagePicker();
      final pickedFile = await picker.pickImage(source: ImageSource.gallery);
      if (pickedFile != null) {
        final bytes = await File(pickedFile.path).readAsBytes();
        setState(() {
          _base64Image = base64Encode(bytes);
        });
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error picking image: $e')),
      );
    }
  }

  Future<void> _uploadPhoto() async {
    if (_base64Image == null) return;
    setState(() => _isLoading = true);
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.user.uid)
          .set({'photo': _base64Image}, SetOptions(merge: true));
      // Navigate to home screen after successful upload
      Navigator.pushReplacementNamed(context, '/home');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error uploading photo: $e')),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final imageWidget = _base64Image != null
        ? Image.memory(base64Decode(_base64Image!), height: 200)
        : _existingPhoto != null
            ? Image.memory(base64Decode(_existingPhoto!), height: 200)
            : const Icon(Icons.account_circle, size: 200, color: Colors.grey);

    return Scaffold(
      appBar: AppBar(title: const Text('Upload Photo')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: _isFetchingPhoto
              ? const CircularProgressIndicator()
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    imageWidget,
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: _isLoading ? null : _pickImage,
                      icon: const Icon(Icons.photo),
                      label: const Text('Pick Image'),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: (_base64Image != null && !_isLoading) ? _uploadPhoto : null,
                      child: _isLoading
                          ? const CircularProgressIndicator()
                          : const Text('Upload & Continue'),
                    ),
                    if (_existingPhoto != null)
                      TextButton(
                        onPressed: () {
                          // Navigate to home screen if the user chooses to skip
                          Navigator.pushReplacementNamed(context, '/home');
                        },
                        child: const Text('Skip'),
                      ),
                  ],
                ),
        ),
      ),
    );
  }
}
