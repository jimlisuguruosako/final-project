//final project
//modes
int mode;
final int INTRO = 1;
final int GAME = 2;
final int GAMEOVER = 3;

//board
int a1, a2, a3;
int b1, b2, b3;
int c1, c2, c3;

//turn
int turn; //1 = X, 2 = O

//winner
int winner; //0 = none, 1 = X, 2 = O, 3 = tie

//backgrounds lol
PImage monkeyBackground;
PImage winBackground;

void setup() {
  monkeyBackground = loadImage("monkey_background.jpg");
  winBackground = loadImage("win.jpg");
  size(600, 600);
  mode = INTRO;
  turn = 1;
  winner = 0;
}

void draw() {
  if (mode == INTRO) {
    intro();
  } else if (mode == GAME) {
    game();
  } else if (mode == GAMEOVER) {
    gameover();
  }
}

void intro() {
  image(monkeyBackground, 0, 0, width, height);
  fill(255);
  textAlign(CENTER);
  textSize(62);
  text("TIC TAC TOE", width/2, 190);
  textSize(28);
  text("2 PLAYER GAME", width/2, 270);

  //start button
  stroke(255);
  strokeWeight(3);
  fill(20, 130, 90);
  rect(175, 340, 250, 75, 10);
  fill(255);
  textSize(30);
  text("START", width/2, 390);
}

void game() {
  background(245, 245, 235);

  //top bar
  noStroke();
  fill(230);
  rect(0, 0, 600, 60);

  fill(0);
  textAlign(CENTER);
  textSize(25);

  if (turn == 1) {
    fill(200, 0, 0);
    text("X's turn", 300, 38);
  } else {
    fill(0, 80, 200);
    text("O's turn", 300, 38);
  }

  //grid
  stroke(30);
  strokeWeight(7);
  line(200, 60, 200, 600);
  line(400, 60, 400, 600);
  line(0, 240, 600, 240);
  line(0, 420, 600, 420);

  drawMark(a1, 100, 150);
  drawMark(a2, 300, 150);
  drawMark(a3, 500, 150);

  drawMark(b1, 100, 330);
  drawMark(b2, 300, 330);
  drawMark(b3, 500, 330);

  drawMark(c1, 100, 510);
  drawMark(c2, 300, 510);
  drawMark(c3, 500, 510);

  checkWinner();
}

void drawMark(int spot, int x, int y) {
  textAlign(CENTER);
  textSize(110);

  if (spot == 1) {
    fill(230, 20, 20);
    text("X", x, y + 38);
  }

  if (spot == 2) {
    fill(20, 100, 230);
    text("O", x, y + 38);
  }
}

void mousePressed() {
  if (mode == INTRO) {
    mode = GAME;
  } else if (mode == GAME) {
    gameClicks();
  } else if (mode == GAMEOVER) {
    restartGame();
  }
}

void gameClicks() {
  //top row
  if (mouseX > 0 && mouseX < 200 && mouseY > 60 && mouseY < 240 && a1 == 0) {
    a1 = turn;
    changeTurn();
  }

  if (mouseX > 200 && mouseX < 400 && mouseY > 60 && mouseY < 240 && a2 == 0) {
    a2 = turn;
    changeTurn();
  }

  if (mouseX > 400 && mouseX < 600 && mouseY > 60 && mouseY < 240 && a3 == 0) {
    a3 = turn;
    changeTurn();
  }

  //middle row
  if (mouseX > 0 && mouseX < 200 && mouseY > 240 && mouseY < 420 && b1 == 0) {
    b1 = turn;
    changeTurn();
  }

  if (mouseX > 200 && mouseX < 400 && mouseY > 240 && mouseY < 420 && b2 == 0) {
    b2 = turn;
    changeTurn();
  }

  if (mouseX > 400 && mouseX < 600 && mouseY > 240 && mouseY < 420 && b3 == 0) {
    b3 = turn;
    changeTurn();
  }

  //bottom row
  if (mouseX > 0 && mouseX < 200 && mouseY > 420 && mouseY < 600 && c1 == 0) {
    c1 = turn;
    changeTurn();
  }

  if (mouseX > 200 && mouseX < 400 && mouseY > 420 && mouseY < 600 && c2 == 0) {
    c2 = turn;
    changeTurn();
  }

  if (mouseX > 400 && mouseX < 600 && mouseY > 420 && mouseY < 600 && c3 == 0) {
    c3 = turn;
    changeTurn();
  }
}

void changeTurn() {
  if (turn == 1) {
    turn = 2;
  } else {
    turn = 1;
  }
}

void checkWinner() {
  //X wins
  if (a1 == 1 && a2 == 1 && a3 == 1) winner = 1;
  if (b1 == 1 && b2 == 1 && b3 == 1) winner = 1;
  if (c1 == 1 && c2 == 1 && c3 == 1) winner = 1;

  if (a1 == 1 && b1 == 1 && c1 == 1) winner = 1;
  if (a2 == 1 && b2 == 1 && c2 == 1) winner = 1;
  if (a3 == 1 && b3 == 1 && c3 == 1) winner = 1;

  if (a1 == 1 && b2 == 1 && c3 == 1) winner = 1;
  if (a3 == 1 && b2 == 1 && c1 == 1) winner = 1;

  //O wins
  if (a1 == 2 && a2 == 2 && a3 == 2) winner = 2;
  if (b1 == 2 && b2 == 2 && b3 == 2) winner = 2;
  if (c1 == 2 && c2 == 2 && c3 == 2) winner = 2;

  if (a1 == 2 && b1 == 2 && c1 == 2) winner = 2;
  if (a2 == 2 && b2 == 2 && c2 == 2) winner = 2;
  if (a3 == 2 && b3 == 2 && c3 == 2) winner = 2;

  if (a1 == 2 && b2 == 2 && c3 == 2) winner = 2;
  if (a3 == 2 && b2 == 2 && c1 == 2) winner = 2;

  //tie
  if (winner == 0 &&
    a1 != 0 && a2 != 0 && a3 != 0 &&
    b1 != 0 && b2 != 0 && b3 != 0 &&
    c1 != 0 && c2 != 0 && c3 != 0) {
    winner = 3;
  }

  if (winner != 0) {
    mode = GAMEOVER;
  }
}


void restartGame() {
  a1 = 0;
  a2 = 0;
  a3 = 0;

  b1 = 0;
  b2 = 0;
  b3 = 0;

  c1 = 0;
  c2 = 0;
  c3 = 0;

  turn = 1;
  winner = 0;

  mode = INTRO;
}
