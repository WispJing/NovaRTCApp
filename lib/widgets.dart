import 'package:flutter/material.dart';

import 'api.dart';

const ink = Color(0xff2e2a26);
const pine = Color(0xff176e5d);
const mint = Color(0xffdcf4ee);
const cream = Color(0xfffbf8f1);
const paper = Color(0xfffffdf9);
const sand = Color(0xffeae3d5);
const muted = Color(0xff716b63);

ThemeData islandTheme() {
  final colors = ColorScheme.fromSeed(seedColor: pine).copyWith(
    primary: pine,
    onPrimary: Colors.white,
    onSurface: ink,
    surface: paper,
    secondaryContainer: mint,
    onSecondaryContainer: pine,
  );
  final shape = OutlineInputBorder(
    borderRadius: BorderRadius.circular(18),
    borderSide: const BorderSide(color: sand, width: 1.5),
  );
  return ThemeData(
    colorScheme: colors,
    scaffoldBackgroundColor: cream,
    appBarTheme: const AppBarTheme(
      backgroundColor: cream,
      surfaceTintColor: Colors.transparent,
      titleTextStyle:
          TextStyle(color: ink, fontSize: 21, fontWeight: FontWeight.w800),
    ),
    navigationBarTheme: const NavigationBarThemeData(
      height: 68,
      backgroundColor: paper,
      indicatorColor: mint,
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: paper,
      enabledBorder: shape,
      border: shape,
      focusedBorder:
          shape.copyWith(borderSide: const BorderSide(color: pine, width: 2)),
    ),
    filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
      minimumSize: const Size(48, 48),
      textStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
    )),
    dividerColor: sand,
  );
}

String stamp(String value) {
  final date = DateTime.tryParse(value)?.toLocal();
  if (date == null) return '';
  String pad(int n) => n.toString().padLeft(2, '0');
  final now = DateTime.now();
  if (DateUtils.isSameDay(date, now))
    return '${pad(date.hour)}:${pad(date.minute)}';
  if (DateUtils.isSameDay(date, DateTime(now.year, now.month, now.day - 1)))
    return '昨天';
  return '${date.year == now.year ? '' : '${date.year}/'}${date.month}/${date.day}';
}

void toast(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}

class Avatar extends StatelessWidget {
  const Avatar(this.name, this.url, {this.size = 48, this.online, super.key});
  final String name, url;
  final double size;
  final bool? online;

  @override
  Widget build(BuildContext context) {
    final source = Api.image(url);
    final fallback = Center(
        child: Text(name.isEmpty ? '?' : name.characters.first,
            style: TextStyle(
                color: pine,
                fontSize: size * .4,
                fontWeight: FontWeight.bold)));
    return Stack(children: [
      Container(
        width: size,
        height: size,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
            color: mint, borderRadius: BorderRadius.circular(size * .38)),
        child: source == null
            ? fallback
            : Image.network(source,
                fit: BoxFit.cover,
                cacheWidth: (size * 3).round(),
                errorBuilder: (_, __, ___) => fallback),
      ),
      if (online != null)
        Positioned(
            bottom: 0,
            right: 0,
            child: Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: paper, width: 2),
                  color: online!
                      ? const Color(0xff2bb59b)
                      : const Color(0xffaba49a)),
            )),
    ]);
  }
}

class Hint extends StatelessWidget {
  const Hint(this.message, {this.action, this.label = '重试', super.key});
  final String message, label;
  final VoidCallback? action;
  @override
  Widget build(BuildContext context) => Container(
        color: const Color(0xffffefc8),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: Row(children: [
          Expanded(
              child: Text(message,
                  style: const TextStyle(color: Color(0xff75501a)))),
          if (action != null) TextButton(onPressed: action, child: Text(label)),
        ]),
      );
}

class Empty extends StatelessWidget {
  const Empty(this.message, {super.key});
  final String message;
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 56, horizontal: 24),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const CircleAvatar(
              radius: 32,
              backgroundColor: mint,
              child: Icon(Icons.spa_rounded, size: 34, color: pine)),
          const SizedBox(height: 16),
          Text(message,
              textAlign: TextAlign.center,
              style: const TextStyle(color: muted)),
        ]),
      );
}
