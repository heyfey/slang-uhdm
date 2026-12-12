interface fi; typedef struct packed { logic [3:0] f; logic g; } s_t; s_t s; endinterface
module top #(parameter int P = 1) (input logic [4:0] d, output logic y);
  fi r [3] ();
  assign r[P].s = d;
  assign y = r[P].s.f[0];
endmodule
