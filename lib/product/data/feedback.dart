
/// Created by Balaji Malathi on 5/3/2025 at 20:51.
class FeedbackType {
  final int id;
  final String name;
  final String icon;

  FeedbackType({required this.id, required this.name, required this.icon});

}

List<FeedbackType> feedbackList = [
  FeedbackType(id: 1, name: 'Feature request', icon: '💡'),
  FeedbackType(id: 2, name: 'Missing features', icon: '🔍'),
  FeedbackType(id: 3, name: 'Difficult to use', icon: '😕'),
  FeedbackType(id: 4, name: 'Too many bugs', icon: '🐛'),
  FeedbackType(id: 5, name: 'App is slow', icon: '🐢'),
  FeedbackType(id: 6, name: 'UI is confusing', icon: '🌀'),
  FeedbackType(id: 7, name: 'Great performance', icon: '⚡'),
  FeedbackType(id: 8, name: 'Useful and productive', icon: '📈'),
  FeedbackType(id: 9, name: 'Love the design', icon: '🎨'),
  FeedbackType(id: 10, name: 'Other', icon: '📝'),
];
