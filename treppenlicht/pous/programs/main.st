PROGRAM main
  VAR
    Taster : BOOL;
    Licht : BOOL;
    T1 : TON;
  END_VAR

(* Treppenlicht: Taster startet Licht, geht nach 5s automatisch aus *)
T1(IN := Licht, PT := T#5s);

IF Taster THEN
    Licht := TRUE;
END_IF;

IF T1.Q THEN
    Licht := FALSE;
END_IF;

END_PROGRAM