class Syllable {
  final String id;
  final String text;
  final String audioUrl;

  const Syllable({required this.id, required this.text, this.audioUrl = ''});
}

final syllablesSample = <Syllable>[
  Syllable(id: 'ma', text: 'ma'),
  Syllable(id: 'pa', text: 'pa'),
  Syllable(id: 'ta', text: 'ta'),
];

