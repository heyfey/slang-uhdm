module top #(parameter int W = 4) (input logic [W-1:0] a_i, output logic [W-1:0] b_o);
  assign b_o = a_i;
endmodule
