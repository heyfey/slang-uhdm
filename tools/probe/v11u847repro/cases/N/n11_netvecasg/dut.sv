package pk;
  typedef logic [3:0] t_t;
endpackage
module top (input logic [3:0] d, output logic [3:0] q);
  wire pk::t_t w;
  assign w = d;
  assign q = w;
endmodule
