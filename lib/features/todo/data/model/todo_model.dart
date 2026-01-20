class TodoModel {
  final String title;
  final String subTitle;

  TodoModel({required this.title, required this.subTitle});

  TodoModel copyWith({String? title, String? subTitle}) {
    return TodoModel(title: title ?? this.title, subTitle: subTitle ?? this.subTitle);
  }

  @override
  String toString() {
    return 'TodoModel(title: $title, subTitle: $subTitle)';
  }
}
