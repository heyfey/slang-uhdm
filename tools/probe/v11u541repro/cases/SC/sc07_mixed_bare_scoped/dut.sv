package pk;
  typedef logic [2:0] size_t;
endpackage
module dut import pk::*; (input logic [7:0] a, output logic [2:0] o, output logic [2:0] p);
  assign o = pk::size_t'(a);
  assign p = size_t'(a);
endmodule
