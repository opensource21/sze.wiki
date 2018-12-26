{:toc}

# Konfiguration des Programms

Benutzer die das Recht _Konfigurator_ haben, bekommen einen Bereich zur Konfiguration angezeigt.
Dieser ist nicht ganz so selbst erklärend wie der Rest und erfordert ein wenig Einarbeitung.

**Wichtig!** Alle Objekte sollten nicht recycelt werden. 
Wenn es einmal der Jahrgang 2013 war, dann sollte das so bleiben und nicht
weil eine Klasse nicht mehr benötigt wird, daraus eine neue erste Klasse gemacht werden. 
Analog gilt es für Schulfächer oder Schüler.
Dies ist wichtig, da zwischen den einzelnen Objekten Beziehungen bestehen.

## Grundkonfiguration
In der Grundkonfiguration werden Schulfächer, Schulämter und Bemerkungsbausteine etc. verwaltet.
Die Konfiguration sollte selbst erklärend sein.

## Jährliche Arbeiten
Manche Schritte müssen einmal im Jahr druch geführt werden. 

### Klasse
Eine Klasse hat nur die Merkmale Jahrgang und Suffix. 
Ersteres ist die Jahreszahl wann die Schüler der Klasse normalerweise eingeschult worden wären.
Die Klasse 5 hat im Schuljahr 2018/19 daher den Eintrag 2014.
Durch den suffix kann ein Zusatz wie a, b oder c vergeben werden.
Wenn die Klasse nicht mehr gebraucht wird, z. B. weil Klassen zusammengelegt werden, kann man auch eine Klasse schließen.
Eine geschlossene Klasse wird dann in der Oberfläche nicht mehr angezeigt.

### Schüler
Hier gibt es im wesentlichen folgendes zu beachten:
- Der Rufname ist nur anzugeben, wenn er vom Vornamen abweicht. 
Dies ist wichtig, damit man in Textbausteinen den richtigen Namen verwendet.

- Die Nummer ist optional und kann zum leichteren Abgleich mit externen Systemen genutzt werden.

## Halbjährliche Arbeiten
Halbjährlich müssen die Halbjahre und Formulare verwaltet werden. 
Außerdem müssen die Zeugnisse intialisiert werden.

### Halbjahr
Halbjahre werden vom Programm automatisch angelegt. 
Es sind aber nacharbeiten nötig:
- Das Halbjahr muss selektierbar gesetzt werden, damit Lehrer es auswählen können.
  Zur einfacheren Dateneingabe, sollte das letzte Halbjahr nicht selektierbar sein.
- Das Ausgabedatum für das Zeugnis sollte gesetzt werden. 
  (Dies kann im Zeugnisformular und auch im Zeugnis selbst überschrieben werden)
- Das Datum wann der Nachteilsausgleich festgestellt wurde, muss angegeben werden.
  (Dies kann im Zeugnisformular und auch im Zeugnis selbst überschrieben werden)

### Zeugnisformulare
Die Zeugnisformulare werden ebenfalls vom Programm automatisch aufgrund der vorherigen Jahre angelegt.
Für jede Klasse gibt es ein separates Zeugnisformular.
- Beim Zeugnisformular ist auch die OppenOffice-Template-Datei hinterlegt.
- Fixer Klassensuffix - wird beim Anlegen von der Klasse übernommen. 
  So kann man später den Suffix der Klasse ändern ohne das sich das auf die Zeugnisse auswirkt.
- Hier sind die Leitsprüche für die Klassen einzutragen. 
  Diese können bei jedem Zeugnis überschrieben werden.
  Nach dem Eintragen muss man einmal das Layout bei der Ausgabe bei einem Zeugnis korrigieren.

### Zeugnisinitialisierung
Hier werden alle Zeugnisse angelegt. 
Man wählt die entsprechenden Zeugnisformular aus, für die man die Initialisierung vornehmen möchte.

**WICHTIG** Man sollte vorher alle Schüler, Klassen und vor allem Fächer sauber angelegt haben.
Nur das Ausgabedatum, Nachteilsausgleichsdatum und die Leitsprüche sollte man möglichst da nach ändern.
Man kann auch mehrmals initialisieren, aber das kann schlimmsten falls zu Datenverlust führen.
