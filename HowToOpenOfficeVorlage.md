{:toc}

# Vorlagenerstellung

Allgemeine Information zu Vorlagen stehen bei [JodReport](http://jodreports.sourceforge.net/?q=node/23). Hier sollen lediglich ein kurze Anleitung und die verwendbaren Felder beschrieben werden. 

## Kurz-Info

### Einfügen eines Feldes

`Einfügen -> Feldbefehl -> Andere (Ctrl+F2)`: Dort beim Reiter `Funktionen` den Punkt `Eingabefeld` anwählen. Unter `Hinweis` den Feldnamen eintragen. In der darauf folgenden Maske einen Text eingeben, der als Platzhalter angezeigt wird. 

### Einfügen einer Bedingung

Man kann auch Bedingungen angeben. Dabei wird als Feldname `JOOScript` eingetragen und als Beschreibung die Bedingung z.B. `[#if klassenstufe < 7]` der optionale Text muss abgeschlossen werden mit `[/#if]`, es kann zwischendrin ein `[#else]` eingefügt werden. 

### Bearbeiten eines Feldes

Den Platzhalter kann man nach Klicken auf das Feld bearbeiten. Den Hinweis kann man ändern, wenn der Cursor direkt vor dem Feld steht und man `Bearbeiten -> Feldbefehl ...` wählt. 

## Felder

Alle Felder sind Text mit Ausnahme von klassenstufe, als Zahl.  


Schulfachname besteht aus dem Typ ('KF','EF','WP') einem Unterstrich '_' und dem Namen des Schulfaches, wobei folgende Zeichen gelöscht werden: /äöüÄÖÜß+-. Beispiele: KF_Mathematik, EF_Franzsich   
AvSv-Verhalten besteht aus dem Typ ('AV','SV') einem Unterstrich '_' und dem Namen der Eigenschaft des Arbeits oder Sozialverhaltens, wobei folgende Zeichen gelöscht werden: /äöüÄÖÜß+-  


  * PLATZHALTER_LEER -&gt; Platzhalter wenn keine Note oder keine Bewertung vorliegt. 
  * bw_&lt;Schulfachname&gt; -&gt; Note des Schulfaches 
  * bw_&lt;Schulfachname&gt;_tg -&gt; Kennzeichen ob man an dem Schulfach Teilgenommen hat (X) oder nicht (/) 
  * schueler_name -&gt; Name des Schülers. 
  * schueler_vorname -&gt; Vorame des Schülers. 
  * schueler_geburtsort 
  * schueler_nummer 
  * schueler_geburtstag 
  * schueler_aufnahmeDatum 
  * schueler_abgangsDatum 
  * klasse -&gt; Name der Klasse 
  * shj_jahr -&gt; Jahr, z.B. 2009/10 
  * shj_halbjahr -&gt; Das Halbjahr 1.Hj. oder 1.+2.Hj. 
  * shj -&gt; 2009/10 1. Hj. 
  * leitspruch 
  * quelleLeitspruch 
  * leitspruch2 
  * quelleLeitspruch2 
  * ausgabeDatum 
  * arbeitsgruppen -&gt; Text welche Arbeitsgruppen besucht wurden. 
  * anzahlFehltageGesamt 
  * anzahlFehltageUnentschuldigt 
  * anzahlVerspaetungen 
  * bemerkung_versetzung -&gt; Text zur Versetzung. 
  * buBewertungsText - Bewertungstext BU 
  * soLBewertungsTextFix - Bewertungstext SoL 
  * avsvbw_&lt;AvSv-Verhalten&gt;_1 -&gt; Arbeits- und Sozialverhalten bestes Verhalten kann sein ' ' oder 'X' 
  * avsvbw_&lt;AvSv-Verhalten&gt;_2 -&gt; kann sein ' ' oder 'X' 
  * avsvbw_&lt;AvSv-Verhalten&gt;_3 -&gt; kann sein ' ' oder 'X' 
  * avsvbw_&lt;AvSv-Verhalten&gt;_4 -&gt; kann sein ' ' oder 'X' 
  * avsvbw_&lt;AvSv-Verhalten&gt;_5 -&gt; Arbeits- und Sozialverhalten schlechtestes Verhalten kann sein ' ' oder 'X' 
  * bemerkung_schwachausreichend -&gt; Text "In den Fächer .... war die Leistung nur schachausreichend. 
  * bemerkung_allgemein -&gt; Allgemeine Bemerkungen 
  * bemerkung_schulamt -&gt; Bemerkungen zu Schulämtern die der Schüler übernommen hat. 
  * titel -&gt; Der anzuzeigende Titel aus ZeugnisArt 
  * abschlussGrad -&gt; Der Grad des Abschlusses. 
  * platzFuerSiegel -&gt; ein Boolean 
  * wp1_1_name -&gt; Name des 1. Wahlpflichtfaches im 1. Hj 
  * wp1_1_note -&gt; Note des 1. Wahlpflichtfaches im 1. Hj 
  * wp1_2_name -&gt; Name des 1. Wahlpflichtfaches im 2. Hj 
  * wp1_2_note -&gt; Note des 1. Wahlpflichtfaches im 2. Hj 
  * wp2_1_name -&gt; Name des 2. Wahlpflichtfaches im 1. Hj 
  * wp2_1_note -&gt; Note des 2. Wahlpflichtfaches im 1. Hj 
  * wp2_2_name -&gt; Name des 2. Wahlpflichtfaches im 2. Hj 
  * wp2_2_note -&gt; Note des 2. Wahlpflichtfaches im 2. Hj 
  * &lt;Schulfachname&gt;_detailInfo -&gt; Für einige Fächer kann man zusätzliche Informationen hinterlegen, z.B. bei NAT (Naturwissenschaften) könnte man hinterlegen Chemie, wenn in dem Jahr der Schwerpunkt darauf lag. 

## Listen

Alle (bzw bei shj nur die bw*-Informationen) obigen Informationen findet man auch in speziellen Listen 

  * shj5_1.bw_&lt;Schulfachname&gt; -&gt; bw_&lt;Schulfachname&gt; für das shj-Klasse5, 1.Hj so kann man eine Historie anzeigen. Gibt es für alle Schulhalbjahre 
  * shj5_1.bw_&lt;Schulfachname&gt;_tg -&gt; bw_&lt;Schulfachname&gt;_tg für das shj-Klasse5, 1.Hj so kann man eine Historie anzeigen. Gibt es für alle Schulhalbjahre 
  * nl.* -&gt; Die Information gefolgt von einem Newline, falls nicht leer. 
  * bs.* -&gt; Die Information zum einfügen in einem Blocksatz (d.h. Tabulator wird eingefügt), falls nicht leer. 
  * nlbs.* -&gt; Die Information gefolgt von einem Tabulator und Newline, falls nicht leer. 
