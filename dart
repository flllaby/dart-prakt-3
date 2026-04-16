import 'dart:io';
import 'dart:math';
import 'dart:convert';
import 'package:characters/characters.dart';
import 'function.dart';
enum Day{
  x("веселый/ая", "😀", 1),
  bananchiki("смеешься", "🤣", 2),
  p("удивлен/а", "🫣", 3),
  s("сонный/ая", "😴", 4),
  f("довольный/ая", "😎", 5),
  g("грустный/ая", "🙁", 6),
  i("удивлен/а", "😲", 7),
  o("очень грустный/ая", "😰", 8),
  v("очень очень грустный/ая", "😭", 9),
  d("напуган/а", "😱", 10);

  const Day(this.nastr, this.sm, this.en);
  final String nastr;
  final String sm;
  final int en;
  
}
void main(){
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
  // final sm = ["😀","🤣","🫣","😴","😎","🙁","😲","😰","😭","😱"];
  // final ns = ["веселый/ая","смеешься","удивлен/а","сонный/ая","довольный/ая","грустный/ая","удивлен/а","очень грустный/ая","очень очень грустный/ая","напуган/а"];
  // final en = [1,2,3,4,5,6,7,8,9,10];
  // final random = Random();
  // final randomsI = random.nextInt(sm.length);
  // var randomsE = sm[randomsI];
  // final randomnI = random.nextInt(ns.length);
  // final randomnE = ns[randomnI];
  // final randomeI = random.nextInt(en.length);
  // final randomeE = en[randomeI];
  final random = Random();
  final r = Day.values;
  final rand = random.nextInt(r.length);
  final randomchek = r[rand];
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
  stdout.encoding = utf8;
  stdout.writeln("Введите свое имя: ");
  String? name = stdin.readLineSync(encoding: utf8);
  print("генерируем случайное настроение...");
  // print("Привет ${name}, твое настроение - ${randomsE} - ${randomnE} (Энергия: ${randomeE}/10)");
  print('Привет ${name}, твое настроение - ${randomchek.sm} - ${randomchek.nastr} (Энергия: ${randomchek.en}/10)');
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
  print("");
  // int code = randomchek.runes.first;
  // print("Юникод вашего эмодзи: U+${code.toRadixString(16).toUpperCase()}");
  print("Юникод вашего эмодзи: U+${randomchek.sm.runes.last.toRadixString(16).toUpperCase()}");
  print("");
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
  print("Хотите просмотреть сложные эмодзи? (y/n): ");
  String? answer = stdin.readLineSync(encoding: utf8)?.toLowerCase();
  if (answer == 'yes' || answer == 'y') {
    sl();
  } else {
    print("\nПрограмма завершена");
  }
}
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
void sl(){
  stdout.encoding = utf8;
  print("Введите строку с эмодзи для анализа:");
  stdout.write("");
  String? input = stdin.readLineSync(encoding: utf8);
  if (input == null || input.isEmpty) {
    print("Вы ничего не ввели, ошибочка");
    return;
  }
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
  int shb = input.length;
  int runel = input.runes.length;
  int ch = input.characters.length;
  print("Анализ строки '$input': ");
  print("- 16-битных единиц: $shb");
  print("- Кодовых точек: $runel");
  print("- Реальных символов: $ch");
  print(input.characters);
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------
  int count = 1;
  for(final runel in input.runes) {
    String char = String.fromCharCode(runel);
    String b = runel.toRadixString(16).toUpperCase();
    String uni = "U+$b";
    print("Символ ${count}: $char - $uni");
    count++;
    print("Спасибо, приходите снова!");
  }
//-----------------------------------------------------------------------------------------------------------------------------------------------------------------------  
}
