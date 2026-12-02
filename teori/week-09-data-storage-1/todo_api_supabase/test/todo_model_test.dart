import 'package:flutter_test/flutter_test.dart';
import 'package:todo_api_supabase/models/todo_model.dart';

void main() {
  test('TodoModel.fromJson memetakan is_done ke isDone', () {
    final todo = TodoModel.fromJson({
      'id': 1,
      'name': 'Belajar Flutter',
      'description': 'Consume API',
      'is_done': true,
    });

    expect(todo.id, 1);
    expect(todo.name, 'Belajar Flutter');
    expect(todo.description, 'Consume API');
    expect(todo.isDone, true);
  });

  test('TodoModel.fromJson memakai nilai default jika field null', () {
    final todo = TodoModel.fromJson({'id': 2});

    expect(todo.name, '');
    expect(todo.description, '');
    expect(todo.isDone, false);
  });

  test('TodoModel.toJson menghasilkan key sesuai kolom tabel', () {
    final todo = TodoModel(
      id: 3,
      name: 'A',
      description: 'B',
      isDone: false,
    );

    expect(todo.toJson(), {
      'name': 'A',
      'description': 'B',
      'is_done': false,
    });
  });
}
