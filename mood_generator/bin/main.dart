import 'dart:io';
import 'dart:math';
import 'package:characters/characters.dart';

enum Mood {
  happy('\u{1F600}', 'счастливый', 8),
  excited('\u{1F60E}', 'взволнованный', 9),
  loving('\u{1F60D}', 'влюбленный', 10),
  calm('\u{1F60C}', 'спокойный', 5),
  sad('\u{1F622}', 'грустный', 3),
  angry('\u{1F620}', 'злой', 4),
  confused('\u{1F615}', 'растерянный', 6),
  cool('\u{1F913}', 'крутой', 7),
  sleepy('\u{1F634}', 'сонный', 2),
  party('\u{1F389}', 'праздничный', 9);

  final String emoji;
  final String description;
  final int energy;

  const Mood(this.emoji, this.description, this.energy);
}

void main() {
  stdout.write('Введите ваше имя: ');
  final name = stdin.readLineSync()?.trim() ?? 'Друг';
  
  print('\nГенерируем случайное настроение...');
  
  final random = Random();
  final mood = Mood.values[random.nextInt(Mood.values.length)];
  
  print('Привет, $name! Твое настроение: ${mood.emoji} ${mood.description} (энергия: ${mood.energy}/10)');
  
  final unicode = mood.emoji.runes
      .map((r) => 'U+${r.toRadixString(16).toUpperCase().padLeft(4, '0')}')
      .join(', ');
  print('\nЮникод вашего эмодзи: $unicode');
  
  stdout.write('\nХотите просмотреть сложные эмодзи? (да/нет): ');
  final answer = stdin.readLineSync()?.trim().toLowerCase() ?? 'нет';
  
  if (answer == 'да' || answer == 'yes' || answer == 'y' || answer == 'д') {
    stdout.write('Введите комбинацию эмодзи: ');
    final input = stdin.readLineSync()?.trim() ?? '';
    
    if (input.isNotEmpty) {
      analyzeComplexEmoji(input);
    }
  }
  
  print('\nСпасибо, приходите снова!');
}

void analyzeComplexEmoji(String input) {
  print('\nАнализ строки "$input":');
  
  final codeUnitsCount = input.length;
  final codePointsCount = input.runes.length;
  final realCharsCount = input.characters.length;
  
  print('- 16-битных единиц: $codeUnitsCount');
  print('- Кодовых точек: $codePointsCount');
  print('- Реальных символов: $realCharsCount');
  
  print('\nПодробный вывод юникода:');
  
  var index = 1;
  for (final char in input.characters) {
    final runes = char.runes.toList();
    final unicodePoints = runes
        .map((r) => 'U+${r.toRadixString(16).toUpperCase().padLeft(4, '0')}')
        .join(', ');
    
    print('Символ $index: $char → $unicodePoints');
    index++;
  }
}