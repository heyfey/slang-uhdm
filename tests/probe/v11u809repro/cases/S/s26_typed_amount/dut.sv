module leaf #(parameter W = 4) (input [W-1:0] i, output [W-1:0] o);
  assign o = i;
endmodule
module mid #(parameter logic [1:0] P = 2'd2) (input [7:0] e, input b, input p, output [3:0] o);
  leaf #(.W(4)) u(e[3:0] | (1'b1 << P), o);
endmodule
module top(input [7:0] e, input b, input p, output [3:0] o);
  mid #(.P(3)) m(e, b, p, o);
endmodule
