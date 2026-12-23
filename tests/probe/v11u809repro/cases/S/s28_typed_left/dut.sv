module leaf #(parameter W = 4) (input [W-1:0] i, output [W-1:0] o);
  assign o = i;
endmodule
module mid #(parameter logic [1:0] Q = 2'd1, parameter P = 2) (input [7:0] e, input b, input p, output [3:0] o);
  leaf #(.W(4)) u(e[3:0] | (Q << P), o);
endmodule
module top(input [7:0] e, input b, input p, output [3:0] o);
  mid #(.P(1)) m(e, b, p, o);
endmodule
