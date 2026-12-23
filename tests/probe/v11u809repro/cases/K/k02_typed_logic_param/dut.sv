module leaf #(parameter W = 4) (input [W-1:0] i, output [W-1:0] o);
  assign o = i;
endmodule
module mid #(parameter logic [3:0] P = 4'd2) (input [7:0] e, input b, input p, output [3:0] o);
  leaf #(.W(4)) u(e[P:0] | 4'd0, o);
endmodule
module top(input [7:0] e, input b, input p, output [3:0] o);
  mid #(.P(3)) m(e, b, p, o);
endmodule
