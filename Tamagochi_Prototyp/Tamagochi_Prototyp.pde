float hunger = 100;
float hygiene = 100;
float energie = 100;
String eingabe =""; 
Double zeitfaktor ;
boolean nameGegeben= false;
double zeit= 0;
String name = ""; 
boolean verhungert = false;
String filename = "data/haustier.csv";
Table table;

void setup() {
  size(680, 460);
  beduerfnisseLaden();
  textFont(createFont("DigitalDystopia-mL5ma.ttf", 255)); //Hier Die text font muss im selben order wie das programm liegen (könnte ma aber auch ändern warscheinlich)
  //würde final die font nochmal ändern jetzt zum testen passt die 
}


//Knöpfe würde ich maybe später ändern wollen das man mit der maus dinge machen muss für die bedürfnisse
void keyPressed() {
if(!nameGegeben){
  if (key == BACKSPACE){
     if (eingabe.length() > 0) {
      eingabe = eingabe.substring(0, eingabe.length() - 1);
    }
  }
  else if (key == ENTER) {
    name = eingabe; 
    nameGegeben = true;
  } else {
    eingabe += key;
  }
} 
  if (verhungert) {
    if (key == 'r' || key == 'R') {
      resetSpiel();
    }
    return; 
  }
  if (key == 'f' || key == 'F') {
    hunger = min(hunger + 10, 100);
  }
  if (key == 'h' || key == 'H') {
    hygiene = min(hygiene + 10, 100);
  }
  if (key == 'e' || key == 'E') {
    energie = min(energie + 10, 100);
  }
}
void draw() {
  background(0);
if (!nameGegeben) {
    textAlign(CENTER, CENTER);
    fill(255);
    textSize(24);
    text("Gib deinem Haustier einen Namen:", width / 2, height / 2 - 30);

    fill(#1fcfb1);
    textSize(32);
    text(eingabe + "_", width / 2, height / 2 + 15);

    fill(150);
    textSize(14);
    text("Mit ENTER bestätigen", width / 2, height / 2 + 60);
    textAlign(LEFT, BASELINE);
    return;
  }
  if (!verhungert) {
    hunger = max(0, hunger - 0.05);
    hygiene = max(0, hygiene - 0.07);
    energie = max(0, energie - 0.05);
    if (hunger <= 0) {
      verhungert = true;
    }} 
    // das tier stirbt
    else {
    textAlign(CENTER, CENTER);
    fill(#ef4444);
    textSize(32);
    text(name + " ist verhungert!", width / 2, height / 2 - 20);
    fill(255);
    textSize(18);
    text("Drücke [R] zum Zurücksetzen", width / 2, height / 2 + 25);
    textAlign(LEFT, BASELINE);
  }
  //leisten mit label anzeigen
  textSize(18);
  text(name, 20, 370);
  zeichneBalken("Hunger [F]", hunger, 20, 395, #1fcfb1);
  zeichneBalken("Hygiene [H]", hygiene, 170, 395, #38bdf8);
  zeichneBalken("Energie [E]", energie, 320, 395, #facc15);
}
//fals tier stirbt werden dei bedürfnisse resettet
void resetSpiel() {
  hunger = 100;
  hygiene = 100;
  energie = 100;
  verhungert = false;
  beduerfnisseSpeichern();
}
//funktion zum galken zeichnen
void zeichneBalken(String label, float wert, float x, float y, color farbe) {
  fill(farbe);
  text(label, x, y);
  fill(100);
  rect(x, y + 8, 110, 6);
  fill(farbe);
  rect(x, y + 8, map(wert, 0, 100, 0, 110), 6);
}
//bedürfnisse aus der csv laden
void beduerfnisseLaden() {
  File f = new File(sketchPath(filename));
  if (f.exists()) {
    table = loadTable(filename, "header");
    if (table != null && table.getRowCount() > 0) {
      TableRow row = table.getRow(0);
      name = row.getString("name");
      if (name != null && name.trim().length() > 0) {
        nameGegeben = true;
      }
      hunger = row.getFloat("hunger");
      hygiene = row.getFloat("hygiene");
      energie = row.getFloat("energie");
      zeit= row.getDouble("zeit");
      zeit= System.currentTimeMillis()-zeit;
      zeitfaktor= zeit/16;
      hunger= hunger-(0.05*zeitfaktor.floatValue());
      if (hunger <= 0) {
        verhungert = true;
      }
      return;
    }}
  hunger = 100;
  hygiene = 100;
  energie = 100;
}

// speichern der bedürfnisse in die csv datei
void beduerfnisseSpeichern() {
  table = new Table();
  table.addColumn("name");
  table.addColumn("hunger");
  table.addColumn("hygiene");
  table.addColumn("energie");
  table.addColumn("zeit");
  TableRow row = table.addRow();
  row.setString("name",name);
  row.setFloat("hunger", hunger);
  row.setFloat("hygiene", hygiene);
  row.setFloat("energie", energie);
  row.setDouble("zeit", System.currentTimeMillis());
  saveTable(table, filename);
}

//wenn das spiel geschlosssen wird wird einmal gespeichert
void exit() {
  beduerfnisseSpeichern();
  super.exit();
}
