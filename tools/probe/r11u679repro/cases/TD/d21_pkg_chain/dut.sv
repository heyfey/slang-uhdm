package p;
  typedef logic [7:0] w_t;
  typedef w_t [1:0] pair_t;
endpackage
module dut(output logic [31:0] o);
  p::pair_t e;
endmodule
