PROGRAM main
  VAR
    Taster : BOOL;
    Licht : BOOL;
    Ein : BOOL;
    R_Taster : R_TRIG;
    T1 : TON;
  END_VAR

(* Treppenlicht: Tastendruck schaltet 5 s Licht, jeder neue Druck startet
   die Zeit neu, kurz vor dem Ausschalten geht das Licht einmal kurz aus *)
R_Taster(CLK := Taster);

IF R_Taster.Q THEN
    Ein := TRUE;
END_IF;

(* Nachtriggern: im Zyklus des Tastendrucks ist IN FALSE, der Timer startet neu *)
T1(IN := Ein AND NOT R_Taster.Q, PT := T#5s);

IF T1.Q THEN
    Ein := FALSE;
END_IF;

(* Vorwarnung: von 4,0 s bis 4,3 s kurz aus *)
Licht := Ein AND NOT (T1.ET >= T#4s AND T1.ET < T#4300ms);

END_PROGRAM
