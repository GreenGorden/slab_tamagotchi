boolean assetsReady = false;
final int FADE_DURATION_MS = 800;
final int MAX_FADE_STEP_MS = 40;
int fadeElapsedMs = 0;
int lastFadeFrameMs = -1;
PGraphics loadingLayer;

void initialization() {

  // Loading screen
  if (!assetsReady) {
    loadingScreenNormal(g);
    clicked = false;

    // Display the first frame before loading
    if (frameCount == 1) return;

    // Start loading once
    if (frameCount == 2) {
      loadAssets();
      loadPet();
      loadFonts();
    }

    // Check whether all images have loaded
    PImage[] images = {
      house, catBody, catNeutralEyes, catAngryEyes, catLens
    };

    for (PImage img : images) {
      if (img == null || img.width < 0) {
        println("An image failed to load.");
        noLoop();
        return;
      }

      if (img.width == 0) return;
    }

    assetsReady = true;
    activeMenu = this::mainMenu;
    loadingLayer = createGraphics(width, height, P2D);
    fadeElapsedMs = 0;
    lastFadeFrameMs = -1;
    return;
  }

  if (loadingLayer != null) clicked = false;

  // Game
  background(background);
  house();
  activeMenu.run();

  if (loadingLayer != null) drawFade();
  clicked = false;

  if (debug && frameCount % 120 == 0) {
    println(frameRate);
  }
}

void drawFade() {
  // Keep the first house frame fully covered. A slow frame should only
  // advance the fade a little, even if it takes longer than the whole fade.
  int now = millis();
  if (lastFadeFrameMs != -1) {
    int frameMs = now - lastFadeFrameMs;
    fadeElapsedMs += min(frameMs, MAX_FADE_STEP_MS);
  }
  lastFadeFrameMs = now;

  if (fadeElapsedMs >= FADE_DURATION_MS) {
    loadingLayer = null;
    return;
  }

  loadingLayer.beginDraw();
  loadingScreenNormal(loadingLayer);
  loadingLayer.endDraw();

  // Fade the entire loading layer away over the live house and menu.
  float progress = fadeElapsedMs / (float) FADE_DURATION_MS;
  float eased = progress * progress * (3 - 2 * progress);
  pushStyle();
  imageMode(CORNER);
  tint(255, 255 * (1 - eased));
  image(loadingLayer, 0, 0, width, height);
  popStyle();
}
