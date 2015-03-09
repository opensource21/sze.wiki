# A I0001 Schueler als Teil der URL

## Idee
Überlegen, ob man nicht immer einen Schüler verlangt und den in die ZeugnisPath-URL aufnimmt.
net.sf.sze.frontend.zeugnis.ZeugnisController.showZeugnis(Long, Long, Model, RedirectAttributes) muss dann den Schüler ermitteln.

## Grund
Damit hätte man immer den Schüler und kann dann leichter den Vor- und Nachgänger ermitteln.

