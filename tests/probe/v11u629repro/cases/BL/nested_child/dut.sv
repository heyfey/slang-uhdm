module leaf #(parameter int unsigned W = 1) (input logic [W-1:0] a_i, output logic [W-1:0] y_o);
  assign y_o = a_i;
endmodule
module mid #(parameter int unsigned I = 0) (input logic [15:0] a_i);
  localparam int unsigned H = 2**I;
  leaf #(.W(H)) u_leaf (.a_i(a_i[H-1:0]), .y_o());
endmodule
module child #(parameter int unsigned I = 0) (input logic [15:0] a_i);
  mid #(.I(I)) m (.a_i(a_i));
endmodule
module top (input logic [15:0] a);
  child #(.I(2)) u (.a_i(a));
endmodule
