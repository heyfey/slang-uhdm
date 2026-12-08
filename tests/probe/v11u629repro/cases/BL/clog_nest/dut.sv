module leaf #(parameter int unsigned W = 1) (input logic [W-1:0] a_i, output logic [W-1:0] y_o);
  assign y_o = a_i;
endmodule
module child #(parameter int unsigned I = 0) (input logic [15:0] a_i);
  localparam int unsigned H = $clog2(I*8);
  leaf #(.W((H*2)-4)) u_leaf (.a_i(a_i[(H*2)-5:0]), .y_o());
endmodule
module top (input logic [15:0] a);
  child #(.I(2)) u (.a_i(a));
endmodule
