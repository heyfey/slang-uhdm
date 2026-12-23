module top #(parameter logic signed [31:0] W = 3) (input logic [W:0] a_i, output logic [W:0] b_o);
  assign b_o = a_i;
endmodule
