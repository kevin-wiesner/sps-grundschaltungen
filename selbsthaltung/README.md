# Selbsthaltung (SPS / Structured Text)

Die Grundschaltung der Steuerungstechnik, in Structured Text nach IEC 61131-3 mit dem OpenPLC Editor.

## Funktion

Ein kurzer Impuls auf den Starttaster schaltet den Motor ein, er läuft nach dem Loslassen weiter. Der Stoptaster schaltet ab und hat Vorrang.

```pascal
Motor := (Start OR Motor) AND Stop;
```

- `Start OR Motor` ist die Selbsthaltung: Einschalten kann der Taster oder der schon gesetzte eigene Zustand.
- `AND Stop` steht am Ende und überschreibt beides. Werden Start und Stop gleichzeitig gedrückt, gewinnt Stop (Ausschaltvorrang).
- `Stop` ist ein **Öffner**: `TRUE` heisst „nicht betätigt“. Reisst die Leitung, wird der Eingang `FALSE` und der Motor fällt ab, statt sich nicht mehr abschalten zu lassen.

## Signalliste

| Variable | Typ | Richtung | Bedeutung |
|---|---|---|---|
| `Start` | `BOOL` | Eingang | Taster Ein, Schliesser |
| `Stop` | `BOOL` | Eingang | Taster Aus, Öffner (TRUE = nicht betätigt) |
| `Motor` | `BOOL` | Ausgang | Motorschütz |

An echter Hardware: `Start` auf `%IX0.0`, `Stop` auf `%IX0.1`, `Motor` auf `%QX0.0`.

## Testplan

Im Simulator gibt es keinen Öffner, deshalb `Stop` vor dem Test auf `TRUE` setzen (Taster in Ruhe).

| Nr. | Testfall | Erwartetes Verhalten |
|---:|---|---|
| 1 | Kaltstart, `Stop = FALSE` | `Motor` FALSE, `Start` wirkt nicht (wie bei Drahtbruch) |
| 2 | `Stop = TRUE`, `Start` kurz TRUE | `Motor` bleibt TRUE |
| 3 | `Stop` kurz FALSE | `Motor` wird FALSE |
| 4 | `Stop` wieder TRUE | `Motor` bleibt FALSE, kein Selbstanlauf |
| 5 | `Start` TRUE und gleichzeitig `Stop` FALSE | `Motor` bleibt FALSE (Ausschaltvorrang) |

Testfall 4 ist der wichtigste: Eine Anlage, die nach dem Loslassen des Stoptasters oder dem Entriegeln eines Not-Halts von selbst wieder anläuft, ist gefährlich.
