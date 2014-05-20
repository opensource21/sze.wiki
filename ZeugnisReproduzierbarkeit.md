Generell kann es vorkommen, dass man auch nach Jahren noch einmal ein altes Zeugnis drucken muss. Um dies sicherzustellen, werden alle Zeugnisse im [PDF-A](http://de.wikipedia.org/wiki/PDF/A) Format abgelegt. Damit ist sichergestellt, dass das Format und Inhalt 100% stimmen. Was ist aber wenn man Änderungen vornehmen muss, z.B. eine Bemerkung entfernen? Dieser Fall ist komplizierter, da es viele Schlüsseltabellen gibt. Solange sich die Werte in der Schlüsseltabelle oder auch Referenzierten Tabelle nicht geändert haben ist alles in Ordnung. Wenn aber z.B. eine Klasse den Präfix "a" hatte und später keinen Präfix mehr hat, dann wirkt sich das direkt aus. Nachfolgend sind einmal die Problemfälle dargestellt. Eine Besonderheit sind die Bemerkungen, sowohl Schulamts-Bemerkungen als auch normale Bemerkungen. Hier wird der Text aus den Bemerkungsbausteinen kopiert, wenn man speichert und damit fixiert. Ansonsten gibt es bei folgenden Tabellen prinzipiell Probleme: 

  * AG_BEWERTUNG -&gt; ARBEITSGRUPPE Hier kann sich der Name ändern. 
  * AV_SV_BEWERTUNG -&gt; ARBEITS_UND_SOZIAL_VERHALTEN Hier sollte man den Namen möglichst nicht ändern. Die Auswirkungen hängen vom Formular ab. 
  * BEMERKUNG -&gt; BEMERKUNGS_BAUSTEIN Text wird in fixtext gesichert. 
  * KLASSE Präfix 
  * SCHUELER Sämtliche Eintragungen 
  * SCHULAMTS_BEMERKUNG -&gt; SCHULAMT, SCHULAMTS_BEMERKUNGS_BAUSTEIN Name des Schulamts, aber auch der Bemerkungstext, wobei dieser in fixtext gesichert wird. 
  * SCHULFACH -&gt; Name 

Siehe auch das [Datenmodell](SzeDatenmodell). 
