
import 'dart:math';

class NumberGeneratorModel {
  final Random random = Random();

  int firstNumber = 0;
  int secondNumber = 0;

  int correct = 0;
  int incorrect = 0;
  int chances = 10;

  bool gameOver = false;

  //duita no generate gareko 
  void generateNumbers() {
    firstNumber = random.nextInt(100) + 1;

    do {
      secondNumber = random.nextInt(100) + 1;
    } while (firstNumber == secondNumber);
  }

  //highest no ho ki nai check gareko
  void checkAnswer(int selectedNumber) {
    if (gameOver) return;

    if (selectedNumber ==
        (firstNumber > secondNumber
            ? firstNumber
            : secondNumber)) {
      correct++;
    } else {
      incorrect++;
    }

    chances--;

    if (chances == 0) {
      gameOver = true;
    } else {
      generateNumbers();
    }
  }

  // Restart the game.
  void restartGame() {
    correct = 0;
    incorrect = 0;
    chances = 10;
    gameOver = false;

    generateNumbers();
  }
}
