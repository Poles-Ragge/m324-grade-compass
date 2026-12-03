<b> Aufgabe 1.1 </b>

Frage: Was ist der Unterschied zwischen einem lokalen Repository und einem remote Repository?

Antwort:
Local ist auf dem eigenen Gerät, Remote ist auf einen seperaten server.

<b> Aufgabe 1.2 </b>

Frage: Mit welchem Befehl kann ein Repository, welches auf GitHub abgespeichert ist, auf einen lokalen Speicherpfad kopiert werden?

Antworten: git clone [link]

<b> Aufgabe 1.3 </b>

Fragen: Du hast ein lokales Repository. Zwischenzeitig wurde auf dem remote Repository eine Änderung vorgenommen. Mit welchem Befehl kann die Änderung im lokalen Repository übernommen werden?

Antworten: git fetch & git pull

<b> Aufgabe 1.4 </b>

Fragen: Mit welcher Befehlsabfolge können Änderungen an einem lokalen Repository auf ein remote Repository übertragen werden?

Antworten: 

git add .
git commit -m "message"
git push

<b> Aufgabe 1.5 </b>

Frage: Wozu werden Branches genutzt?

Antworten: Um zusammenarbeit zu erleichtern und damit mehrere an einem Projekt gleichzeitig arbeiten können ohne sich zu stören.


<b> Aufgabe 1.8 </b>

git branch [develop/gui]
git checkout [develop/gui]
git merge [main] -m "message"

<b> Aufgabe 1.9 </b>

git branch [develop/gui]
git checkout [develop/gui]
git branch [develop/messages]
git checkout [develop/messages]
git merge [main] -m "message"

