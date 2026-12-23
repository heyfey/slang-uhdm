package p;
  parameter int W = 6;
endpackage
module dut import p::*; (output logic [31:0] o);
  typedef logic [W-1:0] t_t;
  typedef struct packed { t_t a; logic b; } s_t;
  s_t x;
  assign o = x;
endmodule
