class Letter {
  final String id;
  final String char;
  final List<String> examples; // words
  final String audioUrl;
  final String imageUrl;

  const Letter({required this.id, required this.char, required this.examples, this.audioUrl = '', this.imageUrl = ''});
}

final lettersSample = <Letter>[
  Letter(id: 'A', char: 'A', examples: ['avión', 'árbol', 'abeja', 'araña', 'anillo']),
  Letter(id: 'B', char: 'B', examples: ['burro', 'boca', 'barco', 'bola', 'botella']),
  Letter(id: 'C', char: 'C', examples: ['casa', 'cama', 'coche', 'cielo', 'cuchara']),
];

