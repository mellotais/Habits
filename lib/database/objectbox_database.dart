// ignore: depend_on_referenced_packages
import 'package:ob/model/habito.dart';
// ignore: depend_on_referenced_packages
import 'package:path/path.dart' as p;
// ignore: depend_on_referenced_packages
import 'package:path_provider/path_provider.dart';
import 'objectbox.g.dart'; // created by `flutter pub run build_runner build`

class ObjectBoxDatabase {
  late final Store store;
  static late final Box<Habito> habitoBox;

  ObjectBoxDatabase._create(this.store);

  static Future<ObjectBoxDatabase> create() async {
    final docsDir = await getApplicationDocumentsDirectory();
    final store =
        await openStore(directory: p.join(docsDir.path, "obx-example"));
    final database = ObjectBoxDatabase._create(store);
    habitoBox = store.box<Habito>();
    return database;
  }
}
