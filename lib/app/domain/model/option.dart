/// Option model used by Question
class Option {
  final String value;
  final String label;
  final int score;
  final String? color;
  final bool isTextArea;

  Option({
    required this.value,
    required this.label,
    required this.score,
    required this.color,
    required this.isTextArea,
  });

  @override
  String toString() {
    return 'Option(value: $value, label: $label, score: $score, color: $color, isTextArea: $isTextArea)';
  }
}

