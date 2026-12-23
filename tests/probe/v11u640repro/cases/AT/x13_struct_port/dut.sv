typedef struct packed { logic x; logic y; } s_t;
(* keep *) module top (input s_t a, output logic b); assign b = a.x; endmodule
