Cat pet = new Cat(1700, 2600);

class Cat {
  float x;
  float y;
  boolean angry = false;

  Cat(float startX, float startY) {
    x = startX;
    y = startY;
  }

  void display() {
    float spriteWidth = 240;
    float spriteHeight = spriteWidth * catBody.height / catBody.width;
    float left = x - spriteWidth / 2;
    float top = y - spriteHeight;

    PImage eyes = catNeutralEyes;
    if (angry) {
      eyes = catAngryEyes;
    }

    image(catBody, left, top, spriteWidth, spriteHeight);
    image(eyes, left, top, spriteWidth, spriteHeight);
    image(catLens, left, top, spriteWidth, spriteHeight);
  }
}