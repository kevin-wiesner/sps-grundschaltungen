PROGRAM main
  VAR
    Start : BOOL;
    Stop : BOOL;
    Motor : BOOL;
  END_VAR

(* Selbsthaltung: Motor laeuft nach Start weiter, Stop hat Vorrang.
   Stop ist ein Oeffner: TRUE = nicht betaetigt. Bei Drahtbruch faellt der Motor ab. *)
Motor := (Start OR Motor) AND Stop;

END_PROGRAM
