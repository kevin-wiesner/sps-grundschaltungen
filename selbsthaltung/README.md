# Selbsthaltung (SPS / Structured Text)

Die Grundschaltung der Steuerungstechnik, umgesetzt in **Structured Text nach IEC 61131-3** mit dem OpenPLC Editor.

---

## Funktion

Ein kurzer Impuls auf den Starttaster schaltet den Motor ein. Der Motor läuft weiter, auch wenn der Taster losgelassen wird: Die Schaltung hält sich selbst. Der Stoptaster schaltet ab und hat Vorrang.

```pascal
Motor := (Start OR Motor) AND NOT Stop;
```

Eine Zeile, drei Eigenschaften:

- `Start OR Motor`: Einschalten kann entweder der Taster oder der eigene, schon gesetzte Zustand. Das ist die Selbsthaltung.
- `AND NOT Stop`: Steht am Ende und überschreibt beides. Das ist der **Ausschaltvorrang**: Werden Start und Stop gleichzeitig gedrückt, gewinnt Stop.
- Der Ausdruck liest seinen eigenen Ausgang. In der SPS ist das zulässig, weil der Zyklus die Variable von einem Durchlauf zum nächsten behält.

---

## Signalliste

| Variable | Typ | Richtung | Bedeutung |
|---|---|---|---|
| `Start` | `BOOL` | Eingang | Taster Ein, Schliesser |
| `Stop` | `BOOL` | Eingang | Taster Aus |
| `Motor` | `BOOL` | Ausgang | Motorschütz |

**An echter Hardware** wäre `Stop` als **Öffner** auszuführen und die Abfrage entsprechend zu invertieren. Bei einem Drahtbruch in der Stopleitung fällt die Anlage dann von selbst ab, statt sich nicht mehr abschalten zu lassen. Im Simulator ist das als Schliesser umgesetzt, weil es dort keinen Drahtbruch gibt. An der Anlage wäre das ein Fehler.

---

## Testplan

| Nr. | Testfall | Erwartetes Verhalten |
|---:|---|---|
| 1 | `Start` kurz TRUE, dann FALSE | `Motor` bleibt TRUE |
| 2 | `Stop` TRUE | `Motor` wird FALSE |
| 3 | `Stop` wieder FALSE | `Motor` bleibt FALSE, kein Selbstanlauf |
| 4 | `Start` und `Stop` gleichzeitig TRUE | `Motor` bleibt FALSE (Ausschaltvorrang) |
| 5 | Kaltstart | `Motor` FALSE |

Testfall 3 ist der wichtigste: **kein selbsttätiger Wiederanlauf**. Eine Anlage, die nach dem Loslassen des Stoptasters oder dem Entriegeln eines Not-Halts von allein wieder anläuft, ist gefährlich.

---

## Hintergrund

Übungsprojekt. Dieselbe Schaltung steckt in fast jeder Anlagensteuerung, etwa als Freigabe eines Bandmotors oder in der Stern-Dreieck-Schaltung für die Selbsthaltung des Netzschützes.
