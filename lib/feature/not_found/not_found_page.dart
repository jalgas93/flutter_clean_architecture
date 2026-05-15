import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

///Страница, показывающаяся, при не нахождении необходимой страницы в роутинге
@RoutePage(name: 'notFoundPage')
class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: Center(child: Text('LocaleKeys.not_found.tr()'))),
    );
  }
}
