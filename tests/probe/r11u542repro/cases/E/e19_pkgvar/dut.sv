package p;
  parameter int D = 16;
  typedef logic [$clog2(D):0] w_t;
endpackage
module dut (input p::w_t a, output p::w_t b);
  assign b = a;
endmodule
