module top #(parameter int W = 3, localparam int V = W) (input logic [V:0] a_i, input logic [W:0] c_i, output logic [W:0] b_o);
  assign b_o = a_i ^ c_i;
endmodule
