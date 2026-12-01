# Treppenlicht (SPS / Structured Text)

Zeitgesteuertes Licht mit `TON` und `R_TRIG`, in Structured Text nach IEC 61131-3 mit dem OpenPLC Editor.

## Funktion

Ein Tastendruck schaltet das Licht für 5 s ein. Jeder neue Druck startet die Zeit neu. Kurz vor dem Ausschalten (bei 4 s) geht das Licht 0,3 s aus, damit man weiss, dass es gleich dunkel wird.

```pascal
R_Taster(CLK := Taster);
IF R_Taster.Q THEN Ein := TRUE; END_IF;

T1(IN := Ein AND NOT R_Taster.Q, PT := T#5s);
IF T1.Q THEN Ein := FALSE; END_IF;

Licht := Ein AND NOT (T1.ET >= T#4s AND T1.ET < T#4300ms);
```

- Nur die steigende Flanke des Tasters zählt (`R_TRIG`). Dauerdruck schaltet einmal ein, das Licht geht nach 5 s aus.
- Nachtriggern: Im Zyklus eines neuen Drucks ist `IN` für einen Zyklus `FALSE`, der Timer beginnt wieder bei null.
- Die Vorwarnung kommt aus der abgelaufenen Zeit `T1.ET`, dafür braucht es keinen zweiten Timer.

## Signalliste

| Variable | Typ | Richtung | Bedeutung |
|---|---|---|---|
| `Taster` | `BOOL` | Eingang | Lichttaster |
| `Licht` | `BOOL` | Ausgang | Beleuchtung |
| `Ein` | `BOOL` | intern | Laufzeit aktiv |
| `R_Taster` | `R_TRIG` | intern | Flanke des Tasters |
| `T1` | `TON` | intern | Laufzeit 5 s |

An echter Hardware: `Taster` auf `%IX0.0`, `Licht` auf `%QX0.0`. Prellt der Taster, startet jede Flanke die Zeit neu, das ist hier unschädlich.

## Testplan

| Nr. | Testfall | Erwartetes Verhalten |
|---:|---|---|
| 1 | Kaltstart | `Licht` FALSE, `T1.ET` = 0 |
| 2 | `Taster` kurz TRUE | `Licht` geht an |
| 3 | Nach 4 s | `Licht` geht für 0,3 s aus, dann wieder an |
| 4 | Nach 5 s | `Licht` aus |
| 5 | `Taster` nach 3 s erneut kurz TRUE | Zeit beginnt neu, Licht bleibt bis 5 s nach dem zweiten Druck an (Vorwarnung 4 s nach dem zweiten Druck) |
| 6 | `Taster` dauerhaft TRUE | Licht 5 s an (mit Vorwarnung), dann aus, kein erneutes Einschalten |
