module top #(parameter int W = 3) (input logic [W:0] a_i, output logic [W:0] b_o);
  assign b_o = a_i;
endmodule
module top2 #(parameter int V = 1) (input logic [V:0] a_i, output logic [V:0] b_o);
  assign b_o = a_i;
endmodule
