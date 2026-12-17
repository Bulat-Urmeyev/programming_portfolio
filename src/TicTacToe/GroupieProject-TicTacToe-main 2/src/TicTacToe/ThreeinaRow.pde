//Ivan Montano

GameManager gameManager;

// Runs once at startup to set a 600x600 canvas, center text and images, and instantiate GameManager.
void setup() {
  size(600, 600);
  textAlign(CENTER, CENTER);
  imageMode(CENTER);
  gameManager = new GameManager();
}

// Runs continuously every frame to clear the background and render the current game screen.
void draw() {
  background(255);
  gameManager.display();
}

// Handles mouse clicks differently depending on screen: selects board size, places a mark, or returns to welcome.
void mousePressed() {
  if (gameManager.screen.equals("welcome")) {
    if (mouseY < height / 2) {
      gameManager.startGame(3, 3);
    } else {
      gameManager.startGame(8, 4);
    }
  } else if (gameManager.screen.equals("playing")) {
    int clickedCol = mouseX / gameManager.board.cellSize;
    int clickedRow = mouseY / gameManager.board.cellSize;
    gameManager.makeMove(clickedCol, clickedRow);
  } else if (gameManager.screen.equals("win")) {
    gameManager.showWelcome();
  }
}
