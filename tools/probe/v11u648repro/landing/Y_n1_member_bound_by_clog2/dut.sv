package p;
  typedef logic [1:0] t;
endpackage
module dut #(parameter int N = 4) (input logic [15:0] a, output logic [15:0] b);
  typedef struct packed { p::t [$clog2(N)+1:0] m; } s_t;
  s_t v;
  assign v = a;
  assign b = v;
endmodule
