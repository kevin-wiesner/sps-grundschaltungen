# SPS-Grundschaltungen (Structured Text)

Zwei Grundschaltungen der Steuerungstechnik, umgesetzt in **Structured Text nach IEC 61131-3** mit dem OpenPLC Editor. Jede mit eigenem README, Signalliste und Testplan.

| Projekt | Inhalt | Kernbaustein |
|---|---|---|
| [`selbsthaltung/`](selbsthaltung/) | Motor ein per Impuls, hält sich selbst, Stop hat Vorrang | Selbsthaltung mit Ausschaltvorrang |
| [`treppenlicht/`](treppenlicht/) | Tastendruck schaltet Licht, nach 5 s automatisch aus | Einschaltverzögerung `TON` |

Beide sind bewusst klein: Es sind die zwei Muster, aus denen grössere Steuerungen zusammengesetzt sind. Die Selbsthaltung steckt als Freigabe in fast jeder Anlagensteuerung, und mit dem `TON`-Baustein laufen auch die Phasen der [Ampelsteuerung](https://github.com/kevin-wiesner/ampelsteuerung).

## Ausführen

Projektordner im OpenPLC Editor öffnen, kompilieren, Simulation starten, Variablen in den Debugger holen. Die Testfälle stehen im jeweiligen Testplan.

## Hintergrund

Übungsprojekte im Rahmen meiner Vorbereitung auf die Industrieautomation. Die grösseren Projekte: [Ampelsteuerung einer Kreuzung](https://github.com/kevin-wiesner/ampelsteuerung) · [Fussgänger-Bedarfsampel](https://github.com/kevin-wiesner/fussgaenger-ampel)
