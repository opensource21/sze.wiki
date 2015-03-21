# A I0001 Schueler als Teil der URL

## Idee
Überlegen, ob man nicht immer einen Schüler verlangt und den in die ZeugnisPath-URL aufnimmt.
net.sf.sze.frontend.zeugnis.ZeugnisController.showZeugnis(Long, Long, Model, RedirectAttributes) muss dann den Schüler ermitteln.

## Grund
Damit hätte man immer den Schüler und kann dann leichter den Vor- und Nachgänger ermitteln.

## Analyse
Die URL wird aufgerufen nach der Auswahl eines Wertes in der ComboBox. Dies Information
kann aber nur per JS in die URL. Bislang geht die Anwendung auch ohne JS, daher
muss die alte URL bleiben.
Die Alternative jedesmal ein Redirect zu machen, finde ich unschöner als
die URLs.

