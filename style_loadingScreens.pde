
/*void loadingScreenNormal() {
  loadingArt = loadShape(sketchPath("assets/loadingScreen/normal.svg"));
  background(backgroundTheme);
  float angle = TWO_PI * (millis() % 80000) / 80000;
  translate(width - 100, height - 100);
  rotate(angle);
  shapeMode(CENTER);
  shape(loadingArt, 0, 0, width*2 - 100, width*2 - 100);
}
*/

// Draw onto either the main screen or the temporary fade layer.
void loadingScreenNormal(PGraphics target) {
  target.background(backgroundTheme);

  float angle = TWO_PI * (millis() % 80000) / 80000.0;
  float artSize = width * 2 - 100;

  target.pushMatrix();
  target.pushStyle();

  target.translate(width - 100, height - 100);
  target.rotate(angle);

  target.shapeMode(CORNER);
  target.scale(artSize / 100.0);
  target.shape(loadingArt, -50, -50);

  target.popStyle();
  target.popMatrix();
}
