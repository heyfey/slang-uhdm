interface ifc #(parameter W = 4) (input [W-1:0] i);
endinterface
module mid #(parameter P = 2) (input [7:0] e);
  ifc #(.W(4)) u(e[P:0] | 4'd0);
endmodule
module top(input [7:0] e);
  mid #(.P(3)) m(e);
endmodule
