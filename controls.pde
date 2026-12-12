void WASD() {
  if (!keyPressed) {
    return;
  }


  float speed = 16;
  if (((key == 'w' || key == 'W')&&(key == 'a' || key == 'A')) == true) {
    cameraOffsetY -= speed;
    cameraOffsetX -= speed;
  }

  if (((key == 's' || key == 'S')&&(key == 'd' || key == 'D')) == true) {
    cameraOffsetY += speed;
    cameraOffsetX += speed;
  }
  if (key == 'w' || key == 'W') cameraOffsetY -= speed;
  if (key == 'a' || key == 'A') cameraOffsetX -= speed;
  if (key == 's' || key == 'S') cameraOffsetY += speed;
  if (key == 'd' || key == 'D') cameraOffsetX += speed;
}

void houseControls( 
    float bathroomOffsetX, float bathroomOffsetY) {
    WASD();
    if (key == 'e' || key == 'E'){
        cameraOffsetX = bathroomOffsetX;
        cameraOffsetY = bathroomOffsetY;
    }
    if (key == 'q' || key == 'Q'){
        cameraOffsetX = 0;
        cameraOffsetY = 0;
    }
}

boolean clicked = false;
float clickX, clickY;

void mousePressed(){
  if(mouseButton == LEFT) {
    clicked = true;
    clickX = mouseX;
    clickY = mouseY;
  }
}