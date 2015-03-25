# Dinge die schon unter Grails mal gemacht wurden als Archiv.

## Umgesetzt
- 2 Leitsprüche
- AGs kann sich im Schulhalbjahr ändern. Soll anwählbar sein. (Zeugnisweise)
- AvSv (Zeugnisweise) Bewertung A-E (wobei an A-E noch was dran hängt also
  (A - hervoragend, B - gut...).
- Man kann beliebige Bemerkungsbausteine machen.
- Man kann Bemerkungen anhängen.
- Schulämter mit Standard-Bemerkungen (Zeugnisweise)
- Sonderfächer BU(freitext) und SOL die bekommen unterschiedliche Bewertungen
  (CB) als Ausprägungen  (werden Zeugnisweise abgearbeitet)
- Jedem Schulfach kann man in Abhängigkeit von der Jahrgangsstufe eine
  Zusatzinformation geben können.(fachergänzun)
- Zeugnis mit Einlageblatt dabei gilt folgende Regel:
  - Ist die Seitenzahl < 4 wird nichts gemacht.
  - Ist die Seitenzahl = 5 werden die Seiten 1-4 aufs A3 Blatt gepackt, die 5. Seite wird als Einlageblatt genommen.
  - Ist die Seitenzahl = 6 werden die Seiten 3 und 4 aufs Einlageblatt gedruckt, der Rest kommt auf Deckblatt.
  - Rolle Office (Schüler bearbeiten, Klassen lesen) eingeführt.
- Schwachausreichend. Die Information über schwachausreichend sind auch schwer
  zu erreichen. Daher mein Vorschlag, dass man entweder in der Oberfläche bei
  Schwachausreichend die Note kursiv schreibt oder besser ein - anhängt.
  Alternativ packe ich unter die Tabelle den Bemerkungssatz
  "In den Fächern ... sind die Leistungen nur schwach ausreichend."
- Alle PDFs sollen Klassenweise zusammengefasst werden. Idee ein PdfHandler als 1 Objekt in dem alles gesammelt wird.
  Namen _Klassensatz.pdf bzw DB_Klassensatz EB_Klassensatz.pdf. Gleich sauber in Java.
- Wenn eine Freitext-Bemerkung keinen Text bekommt, dann stürzt er beim Erstellen
  des Zeugnisses ab. Das Problem ist, dass das VariableUtility definitiv mindestens
  1 Variable braucht um zu funktionieren. Hier wäre ein Test sinnvoll. In Bemerkungstest integriert.
- Es kann sein, dass eine Klasse geschlossen werden muss. Eine geschlossen Klasse darf
  nicht mehr für die Lehrer auswählbar sein und für diese Klasse, darf auch keine
  Zeugnis-Initialisierung möglich sein.

## Verworfen
- Relevant in nicht relevant umbennen? Kosten /Nutzen -> zu teuer
- Prüfen, ob man wieder die ganze Zeile anklickbar machen sollte. ->
  teilweise unpraktisch
- Performance: Die PDF-Erstellung dauert sehr lange. Hier ein Analyse-Ergebnis (Zeiten in ms)
  - Daten gesammelt: 1026
  - ODT-Erzeugt: 3342
  - PDF-Erzeugt: 22782
  - A3-Erzeugt: 161 Beim ersten Durchlauf nehmen die nicht oo-Prozesse noch Zeit in Anspruch.
  - daten gesammelt: 638
  - ODT-Erzeugt: 1824
  - PDF-Erzeugt: 19966
  - A3-Erzeugt: 61
  - daten gesammelt: 204
  - ODT-Erzeugt: 758
  - PDF-Erzeugt: 19884
  - A3-Erzeugt: 21
  - daten gesammelt: 246
  - ODT-Erzeugt: 566
  - PDF-Erzeugt: 19404
  - A3-Erzeugt: 24
  - daten gesammelt: 210
  - ODT-Erzeugt: 749
  - PDF-Erzeugt: 19656
  - A3-Erzeugt: 20
  - createCompletePdfs: 139
  - Ergebnis: Daten sammeln 0,25 s + OO-Dokumment 0,8 s + PDF erstellen 20s + PDFs aufbereiten: 0,1
Sprich 2 Sekunden ist mein Code 20 Sekunden ist OO, was nicht parallelisierbar ist.

- Hier die Daten für ein normales Zeugnis
  - daten gesammelt: 867
  - ODT-Erzeugt: 1979
  - PDF-Erzeugt: 11393
  - A3-Erzeugt: 58
  - daten gesammelt: 219
  - ODT-Erzeugt: 970
  - PDF-Erzeugt: 10048
  - A3-Erzeugt: 9
  - daten gesammelt: 167
  - ODT-Erzeugt: 418
  - PDF-Erzeugt: 9921
  - A3-Erzeugt: 12
  - daten gesammelt: 169
  - ODT-Erzeugt: 496
  - PDF-Erzeugt: 10001
  - A3-Erzeugt: 7
  - daten gesammelt: 221
  - ODT-Erzeugt: 372
  - PDF-Erzeugt: 9998
  - A3-Erzeugt: 83
  - createCompletePdfs: 100
  - Sprich 1 Sekunden ist mein Code 10 Sekunden ist OO, was nicht parallelisierbar ist.