Runnable activeMenu;

void startScreen(){

}

void food() {
  activeMenu = this::food;
  println("food");
  circleButton(back, 100, height - 100, this::mainMenu);
}

void inventory() {
  activeMenu = this::inventory;
  println("inventory");
  circleButton(back, 100, height - 100, this::mainMenu);
}

void mainMenu() {
  activeMenu = this:: mainMenu;
  circleButton(food, width-100, height-100, this::food);
  circleButton(inventory, width-270, height-100, this::inventory);
  circleButton(hamburger, width - 100, 100, this::menu);
}

void menu() {
  activeMenu = this::menu;
  //println("Menu");
  //circleButton(back, width - 500, 100, this::mainMenu);
  pillButtonIcon(placeholder, "Einstellungen", width-250, 100, 400, this::tempMenu);
  pillButtonIcon(placeholder, "Speichern", width-250, 240, 400, this::tempMenu);
  pillButtonIcon(placeholder, "Beenden", width-250, 380, 400, this::exit);
  pillButtonIcon(back, "Zurück", width - 250, 520, 400, this::mainMenu);
}

void tempMenu() {
  activeMenu = this::tempMenu;
  circleButton(back, 100, height - 100, this::menu);
}

