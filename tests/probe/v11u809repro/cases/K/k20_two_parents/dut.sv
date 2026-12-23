module leaf #(parameter W = 4) (input [W-1:0] i, output [W-1:0] o);
  assign o = i;
endmodule
module mid #(parameter P = 2) (input [7:0] e, output [3:0] o);
  leaf #(.W(4)) u(e[P:0] | 4'd0, o);
endmodule
module top(input [7:0] e, output [3:0] o1, o2, o3);
  mid #(.P(3)) m1(e, o1);
  mid #(.P(1)) m2(e, o2);
  mid m3(e, o3);
endmodule
