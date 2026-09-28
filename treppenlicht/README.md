# Treppenlicht (SPS / Structured Text)

Zeitgesteuertes Ausschalten mit einem `TON`-Timer, umgesetzt in **Structured Text nach IEC 61131-3** mit dem OpenPLC Editor.

---

## Funktion

Ein Tastendruck schaltet das Licht ein. Nach fünf Sekunden geht es von selbst wieder aus.

```pascal
T1(IN := Licht, PT := T#5s);

IF Taster THEN
    Licht := TRUE;
END_IF;

IF T1.Q THEN
    Licht := FALSE;
END_IF;
```

Der Timer wird vom Licht selbst gestartet: `IN := Licht`. Solange das Licht an ist, läuft die Zeit; erreicht sie fünf Sekunden, wird `T1.Q` wahr und schaltet ab. Damit fällt auch `IN` weg, der Timer setzt sich zurück und ist für den nächsten Tastendruck bereit.

---

## Signalliste

| Variable | Typ | Richtung | Bedeutung |
|---|---|---|---|
| `Taster` | `BOOL` | Eingang | Lichttaster |
| `Licht` | `BOOL` | Ausgang | Beleuchtung |
| `T1` | `TON` | intern | Einschaltverzögerung, Instanz mit eigenem Speicher |

---

## Testplan

| Nr. | Testfall | Erwartetes Verhalten |
|---:|---|---|
| 1 | `Taster` kurz TRUE | `Licht` geht an |
| 2 | Nach 5 s | `Licht` geht von selbst aus |
| 3 | `Taster` erneut TRUE | `Licht` geht wieder an, volle 5 s |
| 4 | `Taster` während der Laufzeit erneut TRUE | siehe Bekannte Vereinfachungen |
| 5 | `Taster` dauerhaft TRUE | `Licht` geht etwa alle 5 s für genau einen Zyklus aus und sofort wieder an (siehe Bekannte Vereinfachungen) |
| 6 | Kaltstart | `Licht` FALSE, `T1.ET` = 0 |

---

## Bekannte Vereinfachungen

**Kein Nachtriggern.** Ein zweiter Tastendruck während der Laufzeit verlängert die Zeit nicht — der Timer läuft weiter, weil `IN` durchgehend TRUE bleibt und `TON` nur auf die steigende Flanke von `IN` reagiert. Ein echtes Treppenhauslicht startet die Zeit bei jedem Druck neu.

**Kein Vorwarnen.** Übliche Treppenhausautomaten blinken kurz vor dem Abschalten, damit man nicht im Dunkeln steht.

**Dauerdruck schaltet kurz aus.** Bleibt der Taster gedrückt, setzt `IF T1.Q` das Licht nach 5 s für einen Zyklus auf FALSE, weil die Abschaltung im Programm *nach* dem Einschalten steht. Im nächsten Zyklus ist `T1` zurückgesetzt und der gedrückte Taster schaltet sofort wieder ein. Ergebnis: etwa alle 5 s ein Aus für die Dauer eines SPS-Zyklus — an einer Lampe kaum sichtbar, ein Schütz fällt dabei eventuell gar nicht ab. Eine reale Steuerung würde auf die Tasterflanke (`R_TRIG`) reagieren.

**Kein Entprellen.** An echter Hardware prellt ein Taster; hier wird jeder Zyklus als gültiger Zustand gewertet.

---

## Hintergrund

Übungsprojekt zum Umgang mit dem `TON`-Baustein. Dasselbe Muster — Timer startet sich aus dem eigenen Ergebnis, `T1.Q` löst den nächsten Schritt aus — trägt auch die Phasensteuerung der [Ampelsteuerung](https://github.com/kevin-wiesner/ampelsteuerung).
