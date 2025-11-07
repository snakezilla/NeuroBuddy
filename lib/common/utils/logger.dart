import 'package:logger/logger.dart';

final appLogger = Logger(
  printer: PrettyPrinter(
    colors: false,
    printEmojis: false,
    dateTimeFormat: DateTimeFormat.onlyTimeAndSinceStart,
    methodCount: 0,
  ),
);
