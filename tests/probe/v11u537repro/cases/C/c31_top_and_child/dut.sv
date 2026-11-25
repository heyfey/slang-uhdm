module child #(parameter int W = 1) (input logic [W:0] a_i, output logic [W:0] b_o);
  assign b_o = a_i;
endmodule
module top #(parameter int W = 3) (input logic [W:0] a_i, output logic [W:0] b_o);
  child #(.W(W)) u(.a_i(a_i), .b_o(b_o));
endmodule
