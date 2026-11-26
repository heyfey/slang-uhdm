package pk;
  typedef logic [2:0] size_t;
endpackage
module dut (input logic [7:0] a, output logic [2:0] o);
  always_comb o = pk::size_t'(a);
endmodule
