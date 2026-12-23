package pk;
  localparam int W = 3;
endpackage
module top import pk::*; (input logic [W:0] a_i, output logic [W:0] b_o);
  assign b_o = a_i;
endmodule
