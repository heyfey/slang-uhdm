interface ifc(input [3:0] i);
endinterface
module mid #(parameter P = 2) (input [7:0] e);
  ifc u(e[P:0] | (1'b1 << P));
endmodule
module top(input [7:0] e);
  mid #(.P(3)) r(e);
endmodule
