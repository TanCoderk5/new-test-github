import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../services/image_storage_service.dart';

class PhotoGalleryPage extends StatefulWidget {
  static const String routeName = '/photoGallery';

  const PhotoGalleryPage({super.key});

  @override
  State<PhotoGalleryPage> createState() => _PhotoGalleryPageState();
}

class _PhotoGalleryPageState extends State<PhotoGalleryPage> {
  final ImageStorageService _storageService = ImageStorageService();
  final ImagePicker _picker = ImagePicker();
  List<String> _imagePaths = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadImages();
  }

  // Tải danh sách ảnh đã lưu
  Future<void> _loadImages() async {
    setState(() {
      _isLoading = true;
    });
    final paths = await _storageService.listSavedImages();
    setState(() {
      _imagePaths = paths;
      _isLoading = false;
    });
  }

  // Chụp ảnh bằng Camera hoặc chọn từ Gallery
  Future<void> _pickImage(ImageSource source) async {
    final XFile? pickedFile = await _picker.pickImage(source: source);

    if (pickedFile != null) {
      // Lưu ảnh vào thư mục cục bộ
      final savedPath = await _storageService.saveImage(pickedFile);
      
      if (savedPath != null) {
        // Cập nhật lại danh sách ảnh
        _loadImages();
        _showSnackbar('Đã lưu ảnh thành công!');
      } else {
        _showSnackbar('Lỗi khi lưu ảnh.');
      }
    } else {
       _showSnackbar('Không có ảnh nào được chọn/chụp.');
    }
  }

  // Hiển thị Snackbar thông báo
  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Thư Viện Ảnh Cục Bộ'),
        backgroundColor: Colors.teal,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.teal))
          : _imagePaths.isEmpty
              ? const Center(
                  child: Text(
                    'Chưa có ảnh nào được lưu.\nHãy chụp hoặc chọn ảnh!',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3, // 3 ảnh trên 1 hàng
                      crossAxisSpacing: 8.0,
                      mainAxisSpacing: 8.0,
                      childAspectRatio: 1.0,
                    ),
                    itemCount: _imagePaths.length,
                    itemBuilder: (context, index) {
                      final filePath = _imagePaths[index];
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(8.0),
                        child: Image.file(
                          File(filePath),
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => 
                              const Center(child: Icon(Icons.broken_image, color: Colors.red)),
                        ),
                      );
                    },
                  ),
                ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: <Widget>[
          FloatingActionButton(
            heroTag: 'cameraBtn',
            onPressed: () => _pickImage(ImageSource.camera),
            backgroundColor: Colors.blueAccent,
            child: const Icon(Icons.camera_alt, color: Colors.white),
          ),
          const SizedBox(height: 10),
          FloatingActionButton(
            heroTag: 'galleryBtn',
            onPressed: () => _pickImage(ImageSource.gallery),
            backgroundColor: Colors.green,
            child: const Icon(Icons.photo_library, color: Colors.white),
          ),
        ],
      ),
    );
  }
}