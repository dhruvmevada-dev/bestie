// import 'package:flutter/material.dart';
//
// class AppTheme {
//   // === BLUE-DARK PALETTE ===
//   static const Color accent1 = Color(0xFF38BDF8);   // sky blue
//   static const Color accent2 = Color(0xFF818CF8);   // indigo
//   static const Color accent3 = Color(0xFF6EE7B7);   // mint
//   static const Color accent4 = Color(0xFFF472B6);   // pink (for moments)
//   static const Color accent5 = Color(0xFFFBBF24);   // amber
//   static const Color accent6 = Color(0xFFA78BFA);   // violet
//
//   // Backgrounds
//   static const Color bgDeep   = Color(0xFF020818);
//   static const Color bgDark   = Color(0xFF060D1F);
//   static const Color bgCard   = Color(0xFF0C1A35);
//   static const Color bgCard2  = Color(0xFF0F2040);
//   static const Color bgGlass  = Color(0x1A38BDF8);
//
//   // Text
//   static const Color textWhite = Color(0xFFFFFFFF);
//   static const Color textLight = Color(0xFFCDD9F5);
//   static const Color textMuted = Color(0xFF4A6080);
//
//   // Gradients
//   static const LinearGradient bgGradient = LinearGradient(
//     colors: [Color(0xFF020818), Color(0xFF060D22), Color(0xFF020A1A)],
//     begin: Alignment.topCenter,
//     end: Alignment.bottomCenter,
//   );
//
//   static const LinearGradient skyGradient = LinearGradient(
//     colors: [accent1, accent2],
//     begin: Alignment.topLeft,
//     end: Alignment.bottomRight,
//   );
//
//   static const LinearGradient mintGradient = LinearGradient(
//     colors: [accent3, accent1],
//     begin: Alignment.topLeft,
//     end: Alignment.bottomRight,
//   );
//
//   static const LinearGradient pinkGradient = LinearGradient(
//     colors: [accent4, accent6],
//     begin: Alignment.topLeft,
//     end: Alignment.bottomRight,
//   );
//
//   static const LinearGradient amberGradient = LinearGradient(
//     colors: [accent5, Color(0xFFF97316)],
//     begin: Alignment.topLeft,
//     end: Alignment.bottomRight,
//   );
//
//   static const LinearGradient heroGradient = LinearGradient(
//     colors: [Color(0xFF020818), Color(0xFF0A1628), Color(0xFF020818)],
//     begin: Alignment.topCenter,
//     end: Alignment.bottomCenter,
//   );
//
//   // Card decoration
//   static BoxDecoration cardDecor({Color? borderColor, double radius = 24}) => BoxDecoration(
//     borderRadius: BorderRadius.circular(radius),
//     color: bgCard,
//     border: Border.all(color: (borderColor ?? accent1).withOpacity(0.18), width: 1),
//     boxShadow: [
//       BoxShadow(color: (borderColor ?? accent1).withOpacity(0.08), blurRadius: 24, offset: const Offset(0, 8)),
//     ],
//   );
//
//   // Glass card
//   static BoxDecoration glassDecor({Color? tint, double radius = 24}) => BoxDecoration(
//     borderRadius: BorderRadius.circular(radius),
//     color: (tint ?? accent1).withOpacity(0.06),
//     border: Border.all(color: (tint ?? accent1).withOpacity(0.2), width: 1),
//     boxShadow: [
//       BoxShadow(color: (tint ?? accent1).withOpacity(0.1), blurRadius: 20, spreadRadius: -4),
//     ],
//   );
//
//   // Menu item gradients
//   static final List<List<Color>> menuGradients = [
//     [const Color(0xFF38BDF8), const Color(0xFF818CF8)],
//     [const Color(0xFF818CF8), const Color(0xFFA78BFA)],
//     [const Color(0xFF6EE7B7), const Color(0xFF38BDF8)],
//     [const Color(0xFFFBBF24), const Color(0xFFF97316)],
//     [const Color(0xFFF472B6), const Color(0xFFA78BFA)],
//     [const Color(0xFF6EE7B7), const Color(0xFF818CF8)],
//   ];
// }


import 'package:flutter/material.dart';

class AppTheme {

  // === KHUSHBOO PALETTE ===
  static const Color accent1 = Color(0xFFFFA8C5); // soft pink
  static const Color accent2 = Color(0xFFC4B5FD); // lavender
  static const Color accent3 = Color(0xFFFCD5B5); // peach
  static const Color accent4 = Color(0xFFFF7AA2); // rose
  static const Color accent5 = Color(0xFFFFC36B); // warm amber
  static const Color accent6 = Color(0xFFD8B4FE); // pastel violet

// Backgrounds
  static const Color bgDeep  = Color(0xFF120B16);
  static const Color bgDark  = Color(0xFF1A1120);
  static const Color bgCard  = Color(0xFF24172D);
  static const Color bgCard2 = Color(0xFF2B1C35);
  static const Color bgGlass = Color(0x22FFA8C5);

// Text
  static const Color textWhite = Color(0xFFFFFFFF);
  static const Color textLight = Color(0xFFF6EAF2);
  static const Color textMuted = Color(0xFFB49BB0);


  static const LinearGradient bgGradient = LinearGradient(
    colors: [
      Color(0xFF120B16),
      Color(0xFF1A1120),
      Color(0xFF24172D),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );

  static const LinearGradient skyGradient = LinearGradient(
    colors: [
      Color(0xFFFFA8C5),
      Color(0xFFC4B5FD),
    ],
  );

  static const LinearGradient mintGradient = LinearGradient(
    colors: [
      Color(0xFFFCD5B5),
      Color(0xFFFFA8C5),
    ],
  );

  static const LinearGradient pinkGradient = LinearGradient(
    colors: [
      Color(0xFFFF7AA2),
      Color(0xFFD8B4FE),
    ],
  );

  static const LinearGradient amberGradient = LinearGradient(
    colors: [
      Color(0xFFFFC36B),
      Color(0xFFFFA8C5),
    ],
  );

  static const LinearGradient heroGradient = LinearGradient(
    colors: [
      Color(0xFF120B16),
      Color(0xFF2B1C35),
      Color(0xFF120B16),
    ],
  );



  // Card decoration
  static BoxDecoration cardDecor({Color? borderColor, double radius = 24}) => BoxDecoration(
    borderRadius: BorderRadius.circular(radius),
    color: bgCard,
    border: Border.all(color: (borderColor ?? accent1).withOpacity(0.18), width: 1),
    boxShadow: [
      BoxShadow(color: (borderColor ?? accent1).withOpacity(0.08), blurRadius: 24, offset: const Offset(0, 8)),
    ],
  );

  // Glass card
  static BoxDecoration glassDecor({Color? tint, double radius = 24}) => BoxDecoration(
    borderRadius: BorderRadius.circular(radius),
    color: (tint ?? accent1).withOpacity(0.06),
    border: Border.all(color: (tint ?? accent1).withOpacity(0.2), width: 1),
    boxShadow: [
      BoxShadow(color: (tint ?? accent1).withOpacity(0.1), blurRadius: 20, spreadRadius: -4),
    ],
  );

  static final List<List<Color>> menuGradients = [
    [Color(0xFFFFA8C5), Color(0xFFC4B5FD)],
    [Color(0xFFFFC36B), Color(0xFFFFA8C5)],
    [Color(0xFFFCD5B5), Color(0xFFD8B4FE)],
    [Color(0xFFFF7AA2), Color(0xFFC4B5FD)],
    [Color(0xFFFFC36B), Color(0xFFD8B4FE)],
    [Color(0xFFFCD5B5), Color(0xFFFFA8C5)],
  ];

}