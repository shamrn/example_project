import 'package:example_project/common/runner.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';

Future<void> main() async {
  await dotenv.load(fileName: 'res/config/.develop.env');

  await run();
}
