package p;
  parameter int W = 4;
  typedef logic [W-1:0] t_t;
  typedef struct packed { t_t f; logic g; } s_t;
endpackage
module leaf import p::*; (input s_t a, output s_t b);
  assign b = a;
endmodule
module dut (input logic [4:0] a, output logic [4:0] b);
  leaf u (.a(a), .b(b));
endmodule
