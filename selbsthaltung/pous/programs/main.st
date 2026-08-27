PROGRAM main
  VAR
    Start : BOOL;
    Stop : BOOL;
    Motor : BOOL;
  END_VAR

(* Selbsthaltung: Motor laeuft nach Start weiter, Stop hat Vorrang *)
Motor := (Start OR Motor) AND NOT Stop;

END_PROGRAM