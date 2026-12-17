//Bulat Urmeyev

class Board {
  int boardSize;
  int winLength;
  int cellSize;
  char[][] cells;
  PImage xImage;
  PImage oImage;

  // Initializes the board dimensions, win streak length, cell pixel size, empty cell grid, and X/O images.
  Board(int size, int winCount) {
    boardSize = size;
    winLength = winCount;
    cellSize = width / boardSize;
    cells = new char[boardSize][boardSize];
    xImage = loadImage("x.png");
    oImage = loadImage("o.png");
  }

  // Draws the grid lines across the canvas and renders 'X' or 'O' images centered inside occupied cells.
  void display() {
    stroke(0);
    strokeWeight(3);
    for (int lineIndex = 1; lineIndex < boardSize; lineIndex++) {
      line(lineIndex * cellSize, 0, lineIndex * cellSize, height);
      line(0, lineIndex * cellSize, width, lineIndex * cellSize);
    }

    for (int row = 0; row < boardSize; row++) {
      for (int col = 0; col < boardSize; col++) {
        float centerX = col * cellSize + cellSize / 2.0;
        float centerY = row * cellSize + cellSize / 2.0;
        float markSize = cellSize * 0.65;

        if (cells[row][col] == 'X') {
          image(xImage, centerX, centerY, markSize, markSize);
        }
        if (cells[row][col] == 'O') {
          image(oImage, centerX, centerY, markSize, markSize);
        }
      }
    }
  }

  // Places player's mark at column c and row r if within bounds and currently empty ('\0'), returning true on success.
  boolean placeMark(int col, int row, char player) {
    if (col < 0 || col >= boardSize || row < 0 || row >= boardSize) {
      return false;
    }
    if (cells[row][col] != '\0') {
      return false;
    }
    cells[row][col] = player;
    return true;
  }

  // Checks every cell across four directions (right, down, down-right, down-left) to see if player p has a winning line.
  boolean checkWin(char player) {
    for (int row = 0; row < boardSize; row++) {
      for (int col = 0; col < boardSize; col++) {
        if (hasLineFrom(row, col, 0, 1, player)) {
          return true;
        }
        if (hasLineFrom(row, col, 1, 0, player)) {
          return true;
        }
        if (hasLineFrom(row, col, 1, 1, player)) {
          return true;
        }
        if (hasLineFrom(row, col, 1, -1, player)) {
          return true;
        }
      }
    }
    return false;
  }

  // Steps winLength spaces from (r, c) along (stepR, stepC) and returns true only if all stay in bounds and match p.
  boolean hasLineFrom(int startRow, int startCol, int rowStep, int colStep, char player) {
    for (int step = 0; step < winLength; step++) {
      int checkRow = startRow + step * rowStep;
      int checkCol = startCol + step * colStep;
      if (checkRow < 0 || checkRow >= boardSize || checkCol < 0 || checkCol >= boardSize) {
        return false;
      }
      if (cells[checkRow][checkCol] != player) {
        return false;
      }
    }
    return true;
  }

  // Scans all cells and returns true if no empty ('\0') spaces remain on the board.
  boolean isFull() {
    for (int row = 0; row < boardSize; row++) {
      for (int col = 0; col < boardSize; col++) {
        if (cells[row][col] == '\0') {
          return false;
        }
      }
    }
    return true;
  }
}
