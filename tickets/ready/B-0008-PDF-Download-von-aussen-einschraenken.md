# B PDF Download bei Zugriff von außen verhindern

## Idee
Der Zugriff auf die PDFs sollte beim Zugang von Außerhalb verhindert werden
bzw eingeschränkt.

## Grund
- der Datenschutz bei privaten Rechnern kritisch ist
- das Datenvolumen der Schule begrenzt ist

## Umsetzungsidee

Am Saubersten wäre es zu versuchen, die IP-Adresse des Clients auszuwerten mit
`request.getRemoteAddr()`. Der Nachteil ist, dass man dann die zulässigen
Adressräume konfigurieren muss.
Daher wird der einfachere Weg gewählt und nur geschaut, ob die Anfrage via SSL
reinkommt.

Sollte der Zugriff Remote erfolgen wird das Recht `print:remoteOne` bzw.
`print:remoteAll` gefordert.
Ist diese nicht vorhanden, wird dies in einer Meldung angezeigt und das
Dokument wird nicht ausgeliefert, es ist aber erstellt.