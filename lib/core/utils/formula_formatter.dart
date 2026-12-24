/// Helper to format math and science formulas (NEET / JEE physics, chemistry, math)
/// with clean Unicode symbols, superscripts, and subscripts without requiring
/// heavy external WebView / MathJax overhead.
class FormulaFormatter {
  FormulaFormatter._();

  static const Map<String, String> _superscripts = <String, String>{
    '0': '⁰', '1': '¹', '2': '²', '3': '³', '4': '⁴',
    '5': '⁵', '6': '⁶', '7': '⁷', '8': '⁸', '9': '⁹',
    '+': '⁺', '-': '⁻', '=': '⁼', '(': '⁽', ')': '⁾',
    'n': 'ⁿ', 'i': 'ⁱ', 'x': 'ˣ', 'y': 'ʸ',
  };

  static const Map<String, String> _subscripts = <String, String>{
    '0': '₀', '1': '₁', '2': '₂', '3': '₃', '4': '₄',
    '5': '₅', '6': '₆', '7': '₇', '8': '₈', '9': '₉',
    '+': '₊', '-': '₋', '=': '₌', '(': '₍', ')': '₎',
    'a': 'ₐ', 'e': 'ₑ', 'o': 'ₒ', 'x': 'ₓ', 'h': 'ₕ',
    'k': 'ₖ', 'l': 'ₗ', 'm': 'ₘ', 'n': 'ₙ', 'p': 'ₚ',
    's': 'ₛ', 't': 'ₜ',
  };

  static const Map<String, String> _latexSymbols = <String, String>{
    r'\alpha': 'α',
    r'\beta': 'β',
    r'\gamma': 'γ',
    r'\delta': 'δ',
    r'\epsilon': 'ε',
    r'\theta': 'θ',
    r'\lambda': 'λ',
    r'\mu': 'μ',
    r'\pi': 'π',
    r'\rho': 'ρ',
    r'\sigma': 'σ',
    r'\tau': 'τ',
    r'\phi': 'φ',
    r'\omega': 'ω',
    r'\Delta': 'Δ',
    r'\Omega': 'Ω',
    r'\times': '×',
    r'\cdot': '·',
    r'\div': '÷',
    r'\pm': '±',
    r'\mp': '∓',
    r'\leq': '≤',
    r'\le': '≤',
    r'\geq': '≥',
    r'\ge': '≥',
    r'\neq': '≠',
    r'\approx': '≈',
    r'\equiv': '≡',
    r'\infty': '∞',
    r'\rightarrow': '→',
    r'\to': '→',
    r'\leftarrow': '←',
    r'\uparrow': '↑',
    r'\downarrow': '↓',
    r'^\circ': '°',
    r'\circ': '°',
    r'\degree': '°',
    r'\sqrt': '√',
  };

  /// Formats raw text containing LaTeX or formula markup into readable text.
  static String format(String input) {
    if (input.isEmpty) return input;

    String res = input;

    // 1. Replace \text{...} or \mathrm{...}
    res = res.replaceAllMapped(
      RegExp(r'\\(?:text|mathrm|mathbf)\{([^}]*)\}'),
      (Match m) => m[1] ?? '',
    );

    // 2. Replace \frac{a}{b} with (a/b)
    res = res.replaceAllMapped(
      RegExp(r'\\frac\{([^}]+)\}\{([^}]+)\}'),
      (Match m) => '(${m[1]}/${m[2]})',
    );

    // 3. Replace known LaTeX symbols
    _latexSymbols.forEach((String key, String val) {
      res = res.replaceAll(key, val);
    });

    // 4. Replace superscripts: ^{...} and single ^x
    res = res.replaceAllMapped(RegExp(r'\^\{([^}]+)\}'), (Match m) {
      final String inner = m[1] ?? '';
      return inner.split('').map((String c) => _superscripts[c] ?? c).join('');
    });
    res = res.replaceAllMapped(RegExp(r'\^([0-9+\-nixy])'), (Match m) {
      final String c = m[1] ?? '';
      return _superscripts[c] ?? c;
    });

    // 5. Replace subscripts: _{...} and single _x
    res = res.replaceAllMapped(RegExp(r'_\{([^}]+)\}'), (Match m) {
      final String inner = m[1] ?? '';
      return inner.split('').map((String c) => _subscripts[c] ?? c).join('');
    });
    res = res.replaceAllMapped(RegExp(r'_([0-9+\-aeoxhklmnpst])'), (Match m) {
      final String c = m[1] ?? '';
      return _subscripts[c] ?? c;
    });

    // 6. Strip remaining math delimiters ($...$ or $$...$$)
    res = res.replaceAll(r'$$', '').replaceAll(r'$', '');

    return res;
  }
}
