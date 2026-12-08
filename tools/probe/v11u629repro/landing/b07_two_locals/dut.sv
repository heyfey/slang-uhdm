module leaf #(parameter int unsigned W = 1) (input logic [W-1:0] a_i, output logic [W-1:0] y_o);
  assign y_o = a_i;
endmodule
module child #(parameter int unsigned I = 0) (input logic [15:0] a_i, output logic [15:0] y_o);
  localparam int unsigned G = 2**I; localparam int unsigned H = G;
  logic [15:0] y;
  leaf #(.W(H)) u_leaf (.a_i(a_i[H-1:0]), .y_o(y[G-1:0]));
  assign y_o = y;
endmodule
module top (input logic [15:0] a, output logic [15:0] y);
  child #(.I(2)) u (.a_i(a), .y_o(y));
endmodule
