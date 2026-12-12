boolean debug = true;

void setup() {
  pixelDensity(1);
  //size (1366, 768, P2D); //HD 16:9
  //size (1440, 960, P2D); //HD 4:3
  fullScreen(P2D);

  //noSmooth();
  smooth(8);

  loadingArt = loadShape(sketchPath("assets/loadingScreen/normal.svg"));

  /*
   Anmerkungen:
   P2D: hardware acceleration benutzen
   smooth(), noSmooth(): Anti-Aliasing.
   */
}

void draw() {
  initialization();
}

