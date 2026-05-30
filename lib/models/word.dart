class WordModel {
  final String id;
  final String text;
  final String imageUrl;
  final String audioUrl;

  const WordModel({required this.id, required this.text, this.imageUrl = '', this.audioUrl = ''});
}

final wordsSample = <WordModel>[
  WordModel(id: 'casa', text: 'casa'),
  WordModel(id: 'libro', text: 'libro'),
  WordModel(id: 'sol', text: 'sol'),
];

