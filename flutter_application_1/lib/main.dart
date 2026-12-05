import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Test 1',
      home: const MyHomePage(title: 'Test page 1'),
    );
  }
}

class FirstPage extends StatelessWidget {
  const FirstPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold( // Каркас экрана
      appBar: AppBar(title: const Text('Первая страница')),
      body: Center( 
        child: ElevatedButton(
          child: const Text('Перейти на Вторую страницу'),
          onPressed: () {
            // Функция навигации: "толкаем" новую страницу в стек
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SecondPage()),
            );
          },
        ),
      ),
    );
  }
}

class SecondPage extends StatelessWidget{
  const SecondPage({super.key})

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar:AppBar(titleL const Text('Вторая страница')),
      body: Center(
        child:ElevatedButton(
          child: const Text('Перейти на первую страницу'),
          onPressed:(){
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const FirstPage()),
            );
          },
        ),
      ),
    );
  }
}