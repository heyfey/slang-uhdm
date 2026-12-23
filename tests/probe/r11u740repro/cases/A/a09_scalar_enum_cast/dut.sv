package p;
  typedef enum logic [2:0] { N0, N1, N2 } e_t;
  typedef struct packed { e_t e; logic [3:0] x; } s_t;
  localparam e_t E = e_t'('0);
endpackage
module dut import p::*; (output e_t o);
  assign o = E;
endmodule
