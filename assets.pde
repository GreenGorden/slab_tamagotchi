//pimage
PImage house;
PShape loadingArt;

//pimage Characters
PImage catBody;
PImage catNeutralEyes;
PImage catAngryEyes;
PImage catLens;

//Icons
PShape edit;
PShape exclamation;
PShape food;
PShape inventory;
PShape back;
PShape hamburger;
PShape placeholder;

//fonts
PFont googleRegular;
PFont googleBold;
PFont googleMedium;

//IconsReactions
PShape happy1;
PShape happy2;
PShape happy3;
PShape negative1;
PShape negative2;
PShape negative3;
PShape neutral;

void loadAssets() {
  //scene
  house = requestImage(sketchPath("assets/scenes/house_halfres.png"));

  //Icons
  String iconPath = sketchPath("assets/icons/");
  edit = loadShape(iconPath + "edit.svg");
  exclamation = loadShape(iconPath + "exclamation.svg");
  food = loadShape(iconPath + "food.svg");
  inventory = loadShape(iconPath + "inventory.svg");
  back = loadShape(iconPath + "back.svg");
  hamburger = loadShape(iconPath + "hamburger.svg");
  placeholder = loadShape(iconPath + "placeholder.svg");

  //IconsReactions
  happy1 = loadShape(iconPath + "happy1.svg");
  happy2 = loadShape(iconPath + "happy2.svg");
  happy3 = loadShape(iconPath + "happy3.svg");
  negative1 = loadShape(iconPath + "negative1.svg");
  negative2 = loadShape(iconPath + "negative2.svg");
  negative3 = loadShape(iconPath + "negative3.svg");
  neutral = loadShape(iconPath + "neutral.svg");
}

void loadFonts() {
  String fontPath = sketchPath("assets/fonts/");
  googleRegular = createFont(fontPath + "GoogleSansRounded-Regular.ttf", 100, true);
  googleMedium = createFont(fontPath + "GoogleSansRounded-Medium.ttf", 100, true);
  googleBold = createFont(fontPath + "GoogleSansRounded-Bold.ttf", 100, true);
}

void loadPet() {
  String sitPath = "assets/characters/cat/default/front/sit/";

  catBody = requestImage(sketchPath(sitPath + "body/grey.png"));
  catNeutralEyes = requestImage(sketchPath(sitPath + "face/sclera/neutral_white.png"));
  catAngryEyes = requestImage(sketchPath(sitPath + "face/sclera/angry_white.png"));
  catLens = requestImage(sketchPath(sitPath + "face/lens/black.png"));
}
