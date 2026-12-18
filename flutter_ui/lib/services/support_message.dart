/// Empathetic human-centered supportive messaging.
///
/// The wording is chosen from the reading itself, so it stays put while the
/// user keeps typing and only changes when the reading does.
String supportMessage({
  required String state,
  required int intensity,
  required String action,
}) {
  final readableAction = switch (action) {
    'grounding' => 'a grounding exercise',
    'deep_work' => 'a deep work session',
    'rest' => 'some rest',
    'movement' => 'some movement',
    'light_planning' => 'some light planning',
    _ => action.replaceAll('_', ' '),
  };

  final highMsgs = [
    "You seem quite $state. Let's slow down and try $readableAction.",
    "It looks like you're feeling $state. Trying $readableAction could help you reset.",
    "Feeling this $state is a lot. Try $readableAction to regain balance.",
  ];

  final mediumMsgs = [
    "You seem a bit $state. A small step like $readableAction might help.",
    "You're slightly $state. Consider trying $readableAction.",
    "A bit of $state is noticeable. Trying $readableAction could help.",
  ];

  final lowMsgs = [
    "You seem stable. You can continue your current flow.",
    "You're doing okay. Keep going!",
    "Everything looks balanced. Maintain your current rhythm.",
  ];

  final messages = intensity >= 4
      ? highMsgs
      : (intensity >= 3 ? mediumMsgs : lowMsgs);
  final seed = '$state$action$intensity'.codeUnits.fold(0, (a, b) => a + b);
  return messages[seed % messages.length];
}
