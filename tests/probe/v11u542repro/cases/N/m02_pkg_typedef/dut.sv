package p;
  typedef logic [3:-2] n_t;
endpackage
module dut (input p::n_t s, output p::n_t w);
  assign w = s;
endmodule
