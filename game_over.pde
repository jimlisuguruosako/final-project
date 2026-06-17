void gameover() {

  image(winBackground, 0, 0, width, height);

  fill(0, 150);
  rect(100, 150, 400, 220);

  fill(255);
  textAlign(CENTER);
  textSize(60);

  if (winner == 1) {
    fill(255, 80, 80);
    text("X WINS!", width/2, 230);
  } else if (winner == 2) {
    fill(80, 150, 255);
    text("O WINS!", width/2, 230);
  } else {
    fill(255);
    text("TIE GAME!", width/2, 230);
  }

  fill(255);
  textSize(27);
  text("click anywhere to play again", width/2, 330);
}
