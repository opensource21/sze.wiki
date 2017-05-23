SZE benutzt [Apache shiro](https://shiro.apache.org/index.html) für die Authentifizierung und Authorisierung.

Die Lehrer werden dabei übers LDAP authentifiziert. Hierzu müssen in der 
`application.properties` die Felder `shiro.ldap.url=ldap://localhost:50389`
`shiro.ldap.domain=sze.local` gesetzt werden. 
Damit den Lehrern auch noch eine Rolle zugeordnet werden kann, müssen diese in der
durch die Property `shiro.userAndRole=classpath:userAndRoles.ini` definierte 
Datei eingetragen sein. Zusammen mit einem kaputten Hash, z.B. _$ldap$ldap$ldap=_.
Das ganze wird gefolgt von der Rolle.

Zusätzlich kann man auch _lokale_ Benutzer anlegen. Die benötigen, dann natürlich 
ein echtes Passwort. Dieses wird erzeugt mit 
[Shiro command line hasher](https://shiro.apache.org/command-line-hasher.html) ([download](http://repo1.maven.org/maven2/org/apache/shiro/tools/shiro-tools-hasher/1.3.2/shiro-tools-hasher-1.3.2-cli.jar)).

Nachfolgend eine Beispiel-Konfiguration

    [roles]
    LEHRER=zeugnis:*
    CONFIGURATOR=config:*, bewertung:seeLastNote, print:remoteOne, print:remoteAll
    ADMINISTRATOR=admin:*
    
    [users]
    admin=$shiro1$SHA-256$500000$IyoTBOKdam82+TM6UtjP3Q==$lsR4umjPj/KDcTROKkYkLKK7Dp/8CpJzXMS7ylDz5g8=,CONFIGURATOR,LEHRER,ADMINISTRATOR
    config=$shiro1$SHA-256$500000$IyoTBOKdam82+TM6UtjP3Q==$lsR4umjPj/KDcTROKkYkLKK7Dp/8CpJzXMS7ylDz5g8=,CONFIGURATOR
    lehrer=$shiro1$SHA-256$500000$IyoTBOKdam82+TM6UtjP3Q==$lsR4umjPj/KDcTROKkYkLKK7Dp/8CpJzXMS7ylDz5g8=,LEHRER
    ldapuser=$ldap$ldap$ldap=,LEHRER

## Rechte
Folgende Rechte können vergeben werden:

- __zeugnis:*__ : Alles was man benötigt um Zeugnisse anzulegen
- __admin:*__   : Komplexe admin-Vorgänge für jemand der sich wirklich auskennt.
- __config:*__  : Alles was man braucht um die Zeugnisse zu konfigurieren, Schüler anzulegen etc.
- __print:remoteOne__, __print:remoteAll__: Erlaubt auch bei Remote-Benutzung das Zeugnis für einen oder für eine Klasse herunterzuladen.
- __bewertung:seeLastNote__ : Benutzer mit diesem Recht können die Note vom Vorjahr bei der Eingabe sehen.

Die Rechte-Prüfung erfolgt über die URL bzw. teilweise auch in den Templates.