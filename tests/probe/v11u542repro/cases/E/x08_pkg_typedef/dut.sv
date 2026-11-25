package p;
  parameter int D = 16;
  typedef logic [$clog2(D):0] a_t;
endpackage
module dut (input p::a_t a, output p::a_t b);
  assign b = a;
endmodule
