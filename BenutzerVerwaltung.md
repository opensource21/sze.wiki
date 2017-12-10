SZE benutzt [Apache shiro](https://shiro.apache.org/index.html) für die Authentifizierung und Authorisierung.

Die Lehrer werden dabei übers LDAP authentifiziert. Hierzu müssen in der 
`application.properties` die Felder `shiro.ldap.url=ldap://localhost:50389`
`shiro.ldap.domain=sze.local` gesetzt werden. 
Damit den Lehrern auch noch eine Rolle zugeordnet werden kann, müssen diese in der
durch die Property `shiro.userAndRole=classpath:userAndRoles.ini` definierte 
Datei eingetragen sein. Zusammen mit einem kaputten Hash, z.B. _$ldap$ldap$ldap=_.
Das ganze wird gefolgt von der Rolle. Theoretisch könnte man auch die Rollen im LDAP verwalten,
hier findet man aber leider nicht immer einen so geordneten Stand wie man sich das wünscht.

Ein weiterer Vorteil der Datei ist, dass man zusätzlich _lokale_ Benutzer anlegen kann. 
Die benötigen, dann natürlich ein echtes Passwort. Dieses wird erzeugt mit 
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

## Skript zum erstellen einer userAndRoles.ini
Nachfolgendes Skript sichert die ersten 11 Zeilen von der alten Datei und erstellt den Rest mit ldapsearch

    #!/bin/bash
    CONFIG_PATH="<pfad zur konfiguration"
    INI="userAndRoles.ini"
    
    TMP_INI=/tmp/$INI
    ORG_INI=$CONFIG_PATH/$INI
    DIFF=/tmp/diff
    
    IGNORE="MustermannIgnore"
    CONFIG_USER="MustermanConfig"
    ROLES="LEHRER"
    
    head -n11 $ORG_INI > $TMP_INI
    
    ldapsearch -x  -y .ldappasswd -H ldap://<ip-adresse>:389 -b "ou=Lehrer,dc=SZE,dc=loc"  '(&(objectClass=user))' sAMAccountName |\
    grep -B2  sAMA |grep -v '\-\-' |  grep -v dn|sed 's/sAMAccountName: \(.*\)/\1/g'| \
    while read lehrer ; do
       if [[ $lehrer =~ ^#.* ]]; then
          echo $lehrer >> $TMP_INI;
       else 
          if [[ ! $IGNORE =~ $lehrer ]]; then
            if [[ $CONFIG_USER =~ $lehrer ]]; then
              roles="$ROLES,CONFIGURATOR"
            else 
              roles=$ROLES
            fi
            echo ${lehrer}'=$ldap$ldap$ldap=,'$roles >> $TMP_INI
            # Alles kleingeschrieben noch mal zusätzlich.
            echo ${lehrer,,}'=$ldap$ldap$ldap=,'$roles >> $TMP_INI
          fi
       fi
    done
    diff $TMP_INI $ORG_INI > $DIFF
    if [[ -s $DIFF ]]; then
        #mail
        mail -s "Neue Lehrer" admin@wichtig.de < $DIFF
        #cat $DIFF 
        mv $ORG_INI $ORG_INI.bak
        mv $TMP_INI $ORG_INI
        chown sze.lehrer $ORG_INI
        chmod 600 $ORG_INI
        /<pfade zum init.skript>/init.sh restart
    fi
