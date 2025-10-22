import UIKit

class ViewController: UIViewController {

    @IBOutlet weak var leftDiceImageView: UIImageView!
    @IBOutlet weak var rightDiceImageView: UIImageView!

    // Массив имён картинок для кубиков
    let diceImages = ["dice1", "dice2", "dice3", "dice4", "dice5", "dice6"]

    override func viewDidLoad() {
        super.viewDidLoad()
        // При запуске показываем кубики с единицами
        leftDiceImageView.image = UIImage(named: "dice1")
        rightDiceImageView.image = UIImage(named: "dice1")
    }

    // MARK: - Нажатие кнопки Roll
    @IBAction func rollButtonPressed(_ sender: UIButton) {
        rollDiceWithAnimation()
    }

    // MARK: - Функция броска кубиков
    func rollDice() {
        leftDiceImageView.image = UIImage(named: diceImages.randomElement()!)
        rightDiceImageView.image = UIImage(named: diceImages.randomElement()!)
    }

    // MARK: - Анимация + Вибрация
    func rollDiceWithAnimation() {
        // Вибрация (тактильный отклик)
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()

        // Анимация: лёгкое "мигание" кубиков
        UIView.animate(withDuration: 0.15, animations: {
            self.leftDiceImageView.alpha = 0.3
            self.rightDiceImageView.alpha = 0.3
        }) { _ in
            // Меняем кубики
            self.rollDice()
            // Возвращаем прозрачность обратно
            UIView.animate(withDuration: 0.15) {
                self.leftDiceImageView.alpha = 1.0
                self.rightDiceImageView.alpha = 1.0
            }
        }
    }
    // MARK: - Обработка встряхивания (Shake-to-Roll)
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        // Разрешаем контроллеру получать события shake
        becomeFirstResponder()
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)
        resignFirstResponder()
    }

    // Позволяем контроллеру быть "первым респондентом" (иначе shake не сработает)
    override var canBecomeFirstResponder: Bool {
        return true
    }

    // Когда пользователь встряхивает телефон
    override func motionEnded(_ motion: UIEvent.EventSubtype, with event: UIEvent?) {
        if motion == .motionShake {
            rollDiceWithAnimation()
        }
    }

}

