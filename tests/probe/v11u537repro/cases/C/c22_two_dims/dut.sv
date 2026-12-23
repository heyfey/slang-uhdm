module top #(parameter int W = 2) (input logic [W:0][W:0] a_i, output logic [W:0][W:0] b_o);
  assign b_o = a_i;
endmodule
