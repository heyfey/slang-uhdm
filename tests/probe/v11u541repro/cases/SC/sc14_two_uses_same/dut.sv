package pk;
  typedef logic [2:0] size_t;
endpackage
module dut (input logic [7:0] a, input logic [7:0] b, output logic [2:0] o, output logic [2:0] p);
  assign o = pk::size_t'(a);
  assign p = pk::size_t'(b);
endmodule
