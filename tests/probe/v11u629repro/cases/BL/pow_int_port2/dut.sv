module leaf #(parameter int unsigned W = 1) (input logic [W-1:0] a_i, output logic [W-1:0] y_o);
  assign y_o = a_i;
endmodule
module child #(parameter int I = 0, parameter int H = 4) (input logic [15:0] a_i);
  leaf #(.W(H)) u_leaf (.a_i(a_i[H-1:0]), .y_o());
endmodule
module top (input logic [15:0] a);
  child #(.I(2), .H(2**2)) u (.a_i(a));
  child #(.I(3), .H(2**3)) u2 (.a_i(a));
endmodule
