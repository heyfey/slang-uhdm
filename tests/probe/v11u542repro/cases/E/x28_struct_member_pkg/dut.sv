package p;
  parameter int D = 8;
  typedef struct packed { logic [$clog2(D):0] x; logic y; } s_t;
endpackage
module dut (input p::s_t a, output p::s_t b);
  assign b = a;
endmodule
