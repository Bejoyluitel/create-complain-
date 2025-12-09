import 'dart:io';
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:image_picker/image_picker.dart';

class MultiImagePickerWidget extends StatefulWidget {
  final int maxPick;
  final List<File> fileList;
  final bool isError;
  final Function(List<File>) onPick;
  final Function(int) onRemove;

  const MultiImagePickerWidget({
    super.key,
    this.maxPick = 3,
    required this.fileList,
    this.isError = false,
    required this.onPick,
    required this.onRemove,
  });

  @override
  State<MultiImagePickerWidget> createState() => _MultiImagePickerWidgetState();
}

class _MultiImagePickerWidgetState extends State<MultiImagePickerWidget> {
  final ImagePicker _picker = ImagePicker();

  Future<void> _pickImages() async {
    final List<XFile>? selected =
        await _picker.pickMultiImage(imageQuality: 70);
    if (selected != null && selected.isNotEmpty) {
      List<File> files = selected.map((e) => File(e.path)).toList();
      // keep only up to maxPick
      final allowed = files.take(widget.maxPick - widget.fileList.length).toList();
      if (allowed.isNotEmpty) widget.onPick(allowed);
    }
  }

  Future<void> _pickFromCamera() async {
    final XFile? photo = await _picker.pickImage(source: ImageSource.camera, imageQuality: 70);
    if (photo != null) {
      widget.onPick([File(photo.path)]);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            ...List.generate(widget.fileList.length, (i) {
              final f = widget.fileList[i];
              return Stack(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8),
                      image: DecorationImage(image: FileImage(f), fit: BoxFit.cover),
                    ),
                  ),
                  Positioned(
                    right: -8,
                    top: -8,
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.red),
                      onPressed: () => widget.onRemove(i),
                    ),
                  ),
                ],
              );
            }),
            if (widget.fileList.length < widget.maxPick)
              GestureDetector(
                onTap: () => _showPickOptions(context),
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.add_a_photo, size: 36, color: Colors.black54),
                ),
              ),
          ],
        ),
        if (widget.isError)
          const Padding(
            padding: EdgeInsets.only(top: 8.0),
            child: Text('Please upload at least one image', style: TextStyle(color: Colors.red)),
          )
      ],
    );
  }

  void _showPickOptions(BuildContext ctx) {
    showModalBottomSheet(
      context: ctx,
      builder: (c) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(leading: const Icon(Icons.photo_library), title: const Text('Gallery'), onTap: () {
              Navigator.pop(c);
              _pickImages();
            }),
            ListTile(leading: const Icon(Icons.camera_alt), title: const Text('Camera'), onTap: () {
              Navigator.pop(c);
              _pickFromCamera();
            }),
          ],
        ),
      ),
    );
  }
}
