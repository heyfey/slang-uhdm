module top #(parameter int unsigned W = 3) (input logic [W:0] a_i, output logic [W:0] b_o);
  assign b_o = a_i;
endmodule
