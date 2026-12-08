module leaf #(parameter int unsigned W = 1) (input logic [W-1:0] a_i, output logic [W-1:0] y_o);
  assign y_o = a_i;
endmodule
module top #(parameter int unsigned I = 2) (input logic [15:0] a);
  localparam int unsigned H = 2**I;
  leaf #(.W(H)) u_leaf (.a_i(a[H-1:0]), .y_o());
endmodule
