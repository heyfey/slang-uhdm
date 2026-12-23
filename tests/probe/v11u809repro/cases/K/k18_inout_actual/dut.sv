module leaf #(parameter W = 4) (inout [W-1:0] io);
endmodule
module mid #(parameter P = 2) (inout [7:0] e);
  leaf #(.W(4)) u(.io(e[P:0]));
endmodule
module top(inout [7:0] e);
  mid #(.P(3)) m(e);
endmodule
