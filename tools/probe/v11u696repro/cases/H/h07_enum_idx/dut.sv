typedef enum int {E0, E1, E2} e_t;
interface fi; logic [3:0] v; endinterface
module top (input logic [3:0] d, output logic y);
  fi r [3] ();
  assign r[E1].v = d;
  assign y = r[E1].v[0];
endmodule
