import 'package:file_selector/file_selector.dart';
import 'package:flutter/material.dart';

import 'api.dart';

const ink = Color(0xff2e2a26);
const pine = Color(0xff176e5d);
const mint = Color(0xffdcf4ee);
const cream = Color(0xfffbf8f1);
const paper = Color(0xfffffdf9);
const sand = Color(0xffeae3d5);
const muted = Color(0xff716b63);
const primary = Color(0xff2bb59b);
const selected = Color(0xffe4f6f1);
const inset = Color(0xfff2ede2);
const composer = Color(0xfff9f5ec);
const strong = Color(0xff93897b);
const danger = Color(0xffc94b4b);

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
    badgeTheme: const BadgeThemeData(
        backgroundColor: primary, textColor: Color(0xff112d26)),
    hoverColor: const Color(0xfff5f0e6),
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
  Color get background {
    const shades = [
      0xfff8a6b2,
      0xffb77dee,
      0xff889df0,
      0xfff7cd67,
      0xffe59266,
      0xff82d5bb,
      0xff8ac68a,
      0xfffc736d,
      0xffd1da49,
      0xff9a835a
    ];
    var hash = 0;
    for (final rune in name.runes) {
      hash = (hash * 31 + String.fromCharCode(rune).codeUnitAt(0)) % 997;
    }
    return Color(shades[hash % shades.length]);
  }

  @override
  Widget build(BuildContext context) {
    final source = Api.image(url);
    final fallback = Center(
        child: Text(
            name.trim().isEmpty
                ? '?'
                : name.trim().characters.first.toUpperCase(),
            style: TextStyle(
                color: Colors.white,
                fontSize: size * .42,
                fontWeight: FontWeight.w800)));
    return Stack(children: [
      Container(
        width: size,
        height: size,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
            color: background,
            shape: BoxShape.circle,
            border: Border.all(color: Colors.white, width: 2),
            boxShadow: const [
              BoxShadow(
                  color: Color(0x1f3d3428), offset: Offset(0, 1), blurRadius: 3)
            ]),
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
              width: (size * .26).clamp(9, 18).toDouble(),
              height: (size * .26).clamp(9, 18).toDouble(),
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

Future<XFile?> pickAttachment({bool imageOnly = false}) async {
  const images = ['jpg', 'jpeg', 'png', 'gif', 'webp', 'bmp'];
  const files = [
    ...images,
    'mp4',
    'mp3',
    'wav',
    'pdf',
    'doc',
    'docx',
    'xls',
    'xlsx',
    'zip'
  ];
  final allowed = imageOnly ? images : files;
  final file = await openFile(acceptedTypeGroups: [
    XTypeGroup(
      label: imageOnly ? '图片' : '文件',
      extensions: allowed,
      mimeTypes: imageOnly ? ['image/*'] : ['*/*'],
    )
  ]);
  if (file != null &&
      (!file.name.contains('.') ||
          !allowed.contains(file.name.split('.').last.toLowerCase()))) {
    throw const RequestError('暂不支持该文件格式');
  }
  return file;
}

typedef MenuChoice = (IconData, String);

Future<String?> actionsFor(
    BuildContext context, Map<String, MenuChoice> choices,
    {Offset? anchor}) {
  if (anchor != null) {
    final size = MediaQuery.sizeOf(context);
    return showMenu<String>(
        context: context,
        position: RelativeRect.fromLTRB(anchor.dx, anchor.dy,
            size.width - anchor.dx, size.height - anchor.dy),
        items: [
          for (final item in choices.entries)
            PopupMenuItem(value: item.key, child: Text(item.value.$2))
        ]);
  }
  return showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
            child: ListView(shrinkWrap: true, children: [
              for (final item in choices.entries)
                ListTile(
                    leading: Icon(item.value.$1,
                        color: item.key == 'recall' ? danger : pine),
                    title: Text(item.value.$2),
                    onTap: () => Navigator.pop(context, item.key)),
            ]),
          ));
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
