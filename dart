import 'dart:io';
import 'dart:math';
import 'dart:convert';
import 'package:characters/characters.dart';
import 'function.dart';
void main(){
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
  final sm = ["😀","🤣","🫣","😴","😎","🙁","😲","😰","😭","😱"];
  final ns = ["веселый/ая","смеешься","удивлен/а","сонный/ая","довольный/ая","грустный/ая","удивлен/а","очень грустный/ая","очень очень грустный/ая","напуган/а"];
  final en = [1,2,3,4,5,6,7,8,9,10];
  final random = Random();
  final randomsI = random.nextInt(sm.length);
  var randomsE = sm[randomsI];
  final randomnI = random.nextInt(ns.length);
  final randomnE = ns[randomnI];
  final randomeI = random.nextInt(en.length);
  final randomeE = en[randomeI];
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
  stdout.encoding = utf8;
  stdout.writeln("Введите свое имя: ");
  String? name = stdin.readLineSync();
  print("генерируем случайное настроение...");
  print("Привет ${name}, твое настроение - ${randomsE} - ${randomnE} (Энергия: ${randomeE}/10)");
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
  print("");
  int code = randomsE.runes.first;
  print("Юникод вашего эмодзи: U+${code.toRadixString(16).toUpperCase()}");
  print("");
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
  print("Хотите просмотреть сложные эмодзи? (y/n): ");
  String? answer = stdin.readLineSync()?.toLowerCase();
  if (answer == 'yes' || answer == 'y') {
    sl();
  } else {
    print("\nПрограмма завершена");
  }
}

void sl(){
  stdout.encoding = utf8;
  print("Введите строку с эмодзи для анализа:");
  stdout.write("");
  
  String? input = stdin.readLineSync();
  
  if (input == null || input.isEmpty) {
    print("Пустая строка. Анализ невозможен.");
    return;
  }

  int shb = input.length;
  int runel = input.runes.length;
  int ch = input.characters.length;
  print("Анализ строки '$input': ");
  print("- 16-битных единиц: $shb");
  print("- Кодовых точек: $runel");
  print("- Реальных символов: $ch");
  print(input.characters);

  int sb = 0;
  int i = 0;

  while (i < input.length) {
    int cd = input.codeUnitAt(i);
    int rune;

    if (cd >= 0xD800 && cd <= 0xDBFF && i + 1 < input.length) {
      int lw = input.codeUnitAt(i + 1);
      if (lw >= 0xDC00 && lw <= 0xDFFF) {
        rune = 0x10000 + ((cd - 0xD800) << 10) + (lw - 0xDC00);
        i += 2;
      } else {
        rune = cd;
        i++;
      }
    } else {
      rune = cd;
      i++;
    }
    
    sb++;
    String h = rune.toRadixString(16).toUpperCase();
    String pokaz = rune > 0xFFFF 
        ? 'U+$h' 
        : 'U+${h.padLeft(4, '0')}';
    
    String char = String.fromCharCode(rune);
    String dd = char;
    
    print("Символ $sb: $dd → $pokaz");
    print("Спасибо, приходите снова!");
    }
}
