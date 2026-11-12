import '../models/quiz_question.dart';

const questions = [
  QuizQuestion(
    "What's the purpose of a StatefulWidget?",
    [
      'Update UI as data changes',
      'Render UI that does not depend on data',
      'Ignore data changes',
      'Update data as UI changes',
    ],
  ),
  QuizQuestion(
    'What are the main building blocks of Flutter UIs?',
    [
      'Widgets',
      'Components',
      'Blocks',
      'Functions',
    ],
  ),
  QuizQuestion(
    'How are Flutter UIs built?',
    [
      'By combining widgets in code',
      'By using a visual drag-and-drop editor',
      'By defining screens in XML files',
      'By writing HTML and CSS',
    ],
  ),
  QuizQuestion(
    'Where does data that can change live in a StatefulWidget?',
    [
      'In the State class',
      'In a global variable outside the widget',
      'Only inside the build method',
      'In the widget constructor',
    ],
  ),
  QuizQuestion(
    'Which method tells Flutter to rebuild after data changes?',
    [
      'setState',
      'rebuildNow',
      'notifyListeners',
      'markDirty',
    ],
  ),
  QuizQuestion(
    'What does the build method return?',
    [
      'A widget tree for the current data',
      'The previous screen',
      'A list of colors',
      'A JSON response',
    ],
  ),
  QuizQuestion(
    'How do you pass data into a StatelessWidget?',
    [
      'Through constructor arguments',
      'By calling setState',
      'By editing the widget after it is created',
      'Through a hidden global map',
    ],
  ),
  QuizQuestion(
    'What happens when you change a variable and call setState?',
    [
      'Flutter runs build again with the new value',
      'The app closes',
      'Only the console log updates',
      'The variable is reset to its first value',
    ],
  ),
  QuizQuestion(
    'Which widget does not keep changing data inside itself?',
    [
      'StatelessWidget',
      'StatefulWidget',
      'State',
      'MaterialApp',
    ],
  ),
  QuizQuestion(
    'What is a widget in Flutter?',
    [
      'An immutable description of part of the UI',
      'A database table',
      'A CSS class',
      'A network request',
    ],
  ),
];
