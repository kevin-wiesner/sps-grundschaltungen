# SPS-Grundschaltungen (Structured Text)

Zwei Grundschaltungen der Steuerungstechnik in Structured Text nach IEC 61131-3, mit dem OpenPLC Editor. Jede hat ein eigenes README mit Signalliste und Testplan.

| Projekt | Inhalt | Baustein |
|---|---|---|
| [`selbsthaltung/`](selbsthaltung/) | Motor ein per Impuls, hält sich selbst, Stop hat Vorrang, Stop als Öffner | Selbsthaltung mit Ausschaltvorrang |
| [`treppenlicht/`](treppenlicht/) | Tastendruck gibt 5 s Licht, Nachtriggern, Vorwarnung vor dem Ausschalten | `TON`, `R_TRIG` |

Beide Muster stecken in grösseren Steuerungen: die Selbsthaltung als Freigabe in fast jeder Anlage, der `TON` in den Phasen der [Ampelsteuerung](https://github.com/kevin-wiesner/ampelsteuerung) und der [Fussgänger-Bedarfsampel](https://github.com/kevin-wiesner/fussgaenger-ampel).

## Ausführen

Projektordner im OpenPLC Editor öffnen, kompilieren, Simulation starten. Die Variablen sind schon in der Debug-Liste eingetragen.
