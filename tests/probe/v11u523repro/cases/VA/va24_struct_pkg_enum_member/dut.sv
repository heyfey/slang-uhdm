package p;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  typedef struct packed { e_t e; logic v; } se_t;
endpackage
module top(input logic [2:0] d, output logic [5:0] o);
  import p::*;
  se_t [1:0] r [2];
  assign r[0] = {d, d};
  assign r[1] = {~d, d};
  assign o = r[d[0]];
endmodule
