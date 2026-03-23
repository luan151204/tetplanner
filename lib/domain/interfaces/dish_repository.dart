import '../entities/dish.dart';

abstract class DishRepository {
  /// Lấy danh sách tất cả món ăn từ Database
  Future<List<Dish>> getDishes();
  
  /// (Tùy chọn) Thêm một món ăn mới vào Database
  Future<void> addDish(Dish dish);

  /// (Tùy chọn) Cập nhật một món ăn trong Database
  Future<void> updateDish(Dish dish);

  /// (Tùy chọn) Xóa một món ăn khỏi Database
  Future<void> deleteDish(int id);
}
