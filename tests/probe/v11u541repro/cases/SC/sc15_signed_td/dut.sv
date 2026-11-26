package pk;
  typedef logic signed [3:0] s4_t;
  typedef bit [3:0] b4_t;
endpackage
module dut (input logic [7:0] a, output logic [3:0] o, output logic [3:0] p);
  assign o = pk::s4_t'(a);
  assign p = pk::b4_t'(a);
endmodule
