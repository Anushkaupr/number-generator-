
import 'package:material_ui/material_ui.dart';
import '../../models/number_generator_model.dart';
import '../../widgets/number_button_widget.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() =>
      _NumberGeneratorPageState();
}

class _NumberGeneratorPageState
    extends State<NumberGeneratorPage> {

  final NumberGeneratorModel model = NumberGeneratorModel();

  @override
  void initState() {
    super.initState();
    model.generateNumbers();
  }

  // Check the selected number.
  void checkAnswer(int selectedNumber) {
    setState(() {
      model.checkAnswer(selectedNumber);
    });
  }

  // Restart the game.
  void restartGame() {
    setState(() {
      model.restartGame();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE6E6FA),

      appBar: AppBar(
        title: const Text(
          "Number Generator App",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFFD8BFD8),
        foregroundColor: Colors.deepPurple,
        centerTitle: true,
      ),

      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const Text(
                "Make Your Choice!",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 71, 71, 174),
                ),
              ),

              const SizedBox(height: 30),

              // Display two number buttons.
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  NumberButtonWidget(
                    number: model.firstNumber,
                    onPressed: model.gameOver
                        ? null
                        : () => checkAnswer(model.firstNumber),
                  ),

                  NumberButtonWidget(
                    number: model.secondNumber,
                    onPressed: model.gameOver
                        ? null
                        : () => checkAnswer(model.secondNumber),
                  ),

                ],
              ),

              const SizedBox(height: 35),

              // Display correct answers.
              Text(
                "Correct: ${model.correct}",
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              // Display incorrect answers.
              Text(
                "Incorrect: ${model.incorrect}",
                style: const TextStyle(
                  fontSize: 20,
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              // Display remaining chances.
              Text(
                "Chances Left: ${model.chances}",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),

              const SizedBox(height: 30),

              // Display final result after 10 chances.
              if (model.gameOver) ...[

                Text(
                  model.correct > model.incorrect
                      ? "You Win!"
                      : "You Lose!",
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: model.correct > model.incorrect
                        ? Colors.green
                        : Colors.red,
                  ),
                ),

                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: restartGame,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 12,
                    ),
                  ),
                  child: const Text(
                    "Play Again",
                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
