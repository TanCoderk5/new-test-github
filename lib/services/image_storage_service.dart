import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:image_picker/image_picker.dart';

// Service quản lý việc lưu trữ và truy xuất ảnh cục bộ.
class ImageStorageService {
  // Tên thư mục con để lưu ảnh trong thư mục tài liệu của ứng dụng
  static const String _imageDirectoryName = 'my_photos';

  // Lấy đường dẫn thư mục lưu trữ ảnh
  Future<String> get _localPath async {
    final directory = await getApplicationDocumentsDirectory();
    final imageDirectory = Directory(join(directory.path, _imageDirectoryName));
    
    // Đảm bảo thư mục tồn tại
    if (!await imageDirectory.exists()) {
      await imageDirectory.create(recursive: true);
    }
    return imageDirectory.path;
  }

  // Hàm lưu ảnh từ XFile (kết quả của image_picker) vào thư mục cục bộ
  Future<String?> saveImage(XFile? pickedFile) async {
    if (pickedFile == null) return null;

    try {
      final localPath = await _localPath;
      final fileName = basename(pickedFile.path);
      // Tạo tên file duy nhất để tránh trùng lặp
      final uniqueFileName = '${DateTime.now().millisecondsSinceEpoch}_$fileName';
      final newPath = join(localPath, uniqueFileName);

      // Sao chép và lưu file ảnh
      final File newImage = await File(pickedFile.path).copy(newPath);
      return newImage.path;
    } catch (e) {
      print('Lỗi khi lưu ảnh: $e');
      return null;
    }
  }

  // Hàm lấy danh sách tất cả các đường dẫn file ảnh đã lưu
  Future<List<String>> listSavedImages() async {
    try {
      final localPath = await _localPath;
      final directory = Directory(localPath);
      
      if (!await directory.exists()) {
        return [];
      }

      final List<FileSystemEntity> entities = await directory.list().toList();
      
      // Lọc ra chỉ các file và sắp xếp theo thứ tự mới nhất trước (dựa trên tên file)
      return entities
          .where((entity) => entity is File)
          .map((entity) => entity.path)
          .toList()
          ..sort((a, b) => b.compareTo(a)); // Sắp xếp giảm dần theo tên/timestamp
    } catch (e) {
      print('Lỗi khi lấy danh sách ảnh: $e');
      return [];
    }
  }
}