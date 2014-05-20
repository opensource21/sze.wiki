Willkommen auf den Seiten vom <b>S</b>chul-<b>Z</b>eugnis-<b>E</b>rsteller (sze). SZE ist ein webbasiertes Programm zum Erstellen von Schulzeugnissen. Aktuell geht es dabei vor allem um Zeugnisse einer Gesamtschule für die 1. bis 10. Klasse. Aber prinzipiell sind auch andere Zeugnisse leicht abbildbar. Bei den Berichtszeugnisse gibt es zur Zeit nur eine Grundfunktionalität zur Erstellung von individualisierten Formularen. Dies ist etwas für die nächste Ausbaustufe. Für eine detailierte Betrachtung siehe [FeatureListe](FeatureListe). 

Wie funktioniert das ganze? SZE wird auf einem Application-Server, i. A. Tomcat installiert. Es kann dann über einen Browser (getestet mit [Firefox](http://www.mozilla-europe.org/de/firefox/)) bedient werden. Das Programm unterscheidet 4 Rollen: 

  * Admin - darf alles und sollte wissen was er tut 
  * Konfigurator - hier muss man schon ein wenig über das Programm wissen. Legt die Schulfächer, AGs, Bemerkungsbausteine etc an. 
  * Sekretariat - relativ einfach gehalten, zum Anlegen und Bearbeiten der Schüler-Datensätze. 
  * Lehrer - muss einen Browser öffnen und die URL eingeben können. Zum Erfassen der Zeugnisdaten. 

Das eigentliche Zeugnis-Layout wird in [OpenOffice.org](http://de.openoffice.org/) festgelegt, es wird aufgebaut auf [JodReport](http://jodreports.sourceforge.net). 

Klingt interessant will ich haben, was muss ich tun? Ich plane eine Demoversion zum Download zu bauen, aber das ist noch in Arbeit. Alternativ kann man sich die Sourcen herunterladen und die Anwendung bauen. Insgesamt hängt alles davon ab, wie der Bedarf ist. Aktuell ist das Programm in einer [Schule](http://www.fsn-buchholz.de/) im Einsatz, da lohnt es sich nicht in die Dokumentation zu investieren. Ich selber mache diese Arbeit ehrenamtlich aber nicht umsonst, die Software ist Opensource aber nicht kostenlos, sprich wenn Sie Veränderungen haben wollen oder eine Erläuterung wie alles zu bedienen ist, müssen Sie dafür bezahlen. Ich denke aber, dass Sie da immer noch sehr günstig bei wegkommen. Super wäre es natürlich wenn jemand sich findet der mitarbeitet und hilft. 

Initial gibt es hier im Wiki ein [SzeHandbuch](SzeHandbuch). 

Wer mehr an den technischen Details interessiert ist, [hier](http://sourceforge.net/projects/sze/) geht es zur entsprechenden Seite. 

***

Zu guter Letzt gilt es einigen zu Danken: 

  * Yusuke Kamiyamane/Pinvoke (<http://www.pinvoke.com>) für seine großartigen Icons 
  * Mirko Nasato für [JodReport](http://jodreports.sourceforge.net) und [JodConverter](http://www.artofsolving.com/opensource/jodconverter)

