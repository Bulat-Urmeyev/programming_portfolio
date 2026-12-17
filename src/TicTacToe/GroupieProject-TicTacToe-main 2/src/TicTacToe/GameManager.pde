// Milo Jones

class GameManager {
  Board board;
  char currentTurn = 'X';
  char winner = ' ';
  String screen = "welcome";

  // Creates a new Board with the chosen size and win length, resets turn and winner state, and switches to "playing".
  void startGame(int size, int winCount) {
    board = new Board(size, winCount);
    currentTurn = 'X';
    winner = ' ';
    screen = "playing";
  }

  // Sets the active screen state back to "welcome".
  void showWelcome() {
    screen = "welcome";
  }

  // Draws the background and delegates rendering to the active screen handler ("welcome", "playing", or "win").
  void display() {
    background(#3C9AD3);
    textSize(20);
    if (screen.equals("welcome")) {
      drawWelcomeScreen();
    } else if (screen.equals("playing")) {
      background(#FFFFFF);
      board.display();
    } else if (screen.equals("win")) {
      drawWinScreen();
    }
  }

  // Renders the title, board-size selection buttons (3x3 and 8x8), and creator credits on the welcome screen.
  void drawWelcomeScreen() {
    fill(0);
    textSize(32);
    text("Choose Board Size", width / 2, 100);

    fill(#FFFFFF);
    strokeWeight(3);
    rect(150, 170, 300, 90);
    fill(0);
    textSize(24);
    text("3 x 3 (3 to win)", width / 2, 215);

    fill(#FFFFFF);
    rect(150, 320, 300, 90);
    fill(0);
    text("8 x 8 (4 to win)", width / 2, 365);
    textSize(20);
    text("By: Bulat, Ivan, Milo", 300,550);
  }

  // Sets the fill color to light green (#52F092); currently unused during gameplay rendering.
  void drawPlayingScreen() {
    fill(#52F092);
  }

  // Displays the end-of-game screen announcing the winning player or a draw and prompting a click to return home.
  void drawWinScreen() {
    background(#C2E8E8);
    fill(#040D0D);
    textSize(36);
    if (winner != ' ') {
      text(winner + " Wins!", width / 2, 240);
    } else {
      text("Draw Game!", width / 2, 240);
    }

    textSize(20);
    text("Click anywhere for welcome screen", width / 2, 330);
  }

  // Attempts to place currentTurn at (col, row), checks for a win or draw, and alternates turns if the game continues.
  void makeMove(int col, int row) {
    boolean moved = board.placeMark(col, row, currentTurn);
    if (moved) {
      if (board.checkWin(currentTurn)) {
        winner = currentTurn;
        screen = "win";
      } else if (board.isFull()) {
        winner = ' ';
        screen = "win";
      } else {
        if (currentTurn == 'X') {
          currentTurn = 'O';
        } else {
          currentTurn = 'X';
        }
      }
    }
  }
}
