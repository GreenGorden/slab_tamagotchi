boolean verhungert = false;
float hunger = 100;

  if (!verhungert) {
  long jetzt = System.currentTimeMillis();
  long vergangeneZeit = jetzt - letzteAktualisierung;

  if (vergangeneZeit >= 1000) {
    float abzug = 100.0 * (vergangeneZeit / dauer24Stunden);

    hunger = max(0, hunger - abzug);
    hygiene = max(0, hygiene - abzug * 0.7); dauert 34 Stunden
    energie = max(0, energie - abzug * 0.5); dauert 48 Stunden

    letzteAktualisierung = jetzt;
  }

  if (hunger <= 0) {
    verhungert = true;
  }
