color backgroundTheme = color(255, 255, 255);
color background = color(255);

final float CircleButtonRadius = 70;

boolean hoverCircleButton(float x, float y) {
  return dist (mouseX, mouseY, x, y) <= CircleButtonRadius;
}

void circleButton(PShape icon, float x, float y, Runnable action) {
  //arguments: (icon, position x, position y, menu)
  pushStyle();
  ellipseMode(CENTER);
  shapeMode(CENTER);
  stroke(#FFFFFF);
  strokeWeight(7);

  boolean hovered = hoverCircleButton(x, y);

  fill(hoverCircleButton(x, y)? #E4D276 : #8CABCE);
  circle(x, y, CircleButtonRadius*2);
  shape(icon, x, y, 100, 100);

  popStyle();

  if (clicked && dist(clickX, clickY, x, y) <= CircleButtonRadius) {
    clicked = false;
    action.run();
  }
}

//pill button

void pill(float x, float y, float w, float h) {
  rectMode(CENTER);
  ellipseMode(CENTER);

  float offset = (w - h) / 2;

  rect(x, y, w - h, h);
  circle(x - offset, y, h);
  circle(x + offset, y, h);
}

final float squareButtonHeight = 120;
final float squareButtonFontSize = 35;
final float squareButtonPadding = 50;

boolean hoverSquareButton(float x, float y, float w) {
  return abs(mouseX - x) <= w/2 &&
    abs(mouseY - y) <= squareButtonHeight/2;
}

void pillButton(String label, int alignment, float x, float y, float w, Runnable action) {
  /* Anmerkung des arguments:
   squareButton(text, LEFT oder CENTER, position x, pos. y, breit, action)
   */

  pushStyle();

  rectMode(CENTER);
  textFont(googleBold, squareButtonFontSize);
  textAlign(alignment, CENTER);

  boolean hovered = hoverSquareButton(x, y, w);

  noStroke();

  int outline = 7;
  // White outline
  fill(#FFFFFF);
  pill(x, y, w + outline, squareButtonHeight + outline);

  // Button background
  fill(hovered ? #E4D276 : #8CABCE);
  pill(x, y, w - outline, squareButtonHeight - outline);

  float textX = x;

  if (alignment == LEFT) {
    textX = x - w/2 + squareButtonPadding;
  }

  fill (#FFFFFF);
  text (label, textX, y);

  popStyle();

  if (clicked &&
    abs(clickX - x) <= w/2 &&
    abs(clickY - y) <= squareButtonHeight/2) {

    clicked = false;
    action.run();
  }
}

void pillButtonIcon(PShape icon, String label, float x, float y, float w, Runnable action) {
  pushStyle();

  rectMode(CENTER);
  shapeMode(CENTER);
  textFont(googleBold, squareButtonFontSize);
  textAlign(LEFT, CENTER);
  boolean hovered = hoverSquareButton(x, y, w);

  noStroke();

  int outline = 10;
  // White outline
  fill(#FFFFFF);
  pill(x, y, w + outline, squareButtonHeight + outline);

  // Button background
  fill(hovered ? #E4D276 : #8CABCE);
  pill(x, y, w - outline, squareButtonHeight - outline);

  float iconSize = 60;
  float iconGap = 16;
  float iconX = x - w/2 + squareButtonHeight/2;
  float textX = iconX + iconSize/2 + iconGap;

  shape(icon, iconX, y, iconSize, iconSize);
  fill(#FFFFFF);
  text(label, textX, y);

  popStyle();

  if (clicked &&
    abs(clickX - x) <= w/2 &&
    abs(clickY - y) <= squareButtonHeight/2) {

    clicked = false;
    action.run();
  }
}
