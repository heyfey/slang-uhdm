module leaf #(parameter W = 4) (input [W-1:0] i, output [W-1:0] o);
  assign o = i;
endmodule
module mid #(parameter P = 0) (input [7:0] e, input b, input p, output [3:0] o);
  leaf #(.W(4)) u(e[3:0] | (4'sb1111 << P), o);
endmodule
module top(input [7:0] e, input b, input p, output [3:0] o);
  mid #(.P(1)) m(e, b, p, o);
endmodule
