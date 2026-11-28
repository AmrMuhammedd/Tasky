enum TaskItemActionsEnum {
  markAsDone(name: "MarkAsDone"),
  delete(name: "Delete"),
  edit(name: "Edit");

  final String name;

  const TaskItemActionsEnum({required this.name});
}
