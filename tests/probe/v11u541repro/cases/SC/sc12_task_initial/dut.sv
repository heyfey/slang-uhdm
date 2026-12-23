package pk;
  typedef logic [2:0] size_t;
endpackage
module dut (input logic [7:0] a, output logic [2:0] o);
  logic [2:0] r;
  initial r = pk::size_t'(a);
  assign o = r;
endmodule
