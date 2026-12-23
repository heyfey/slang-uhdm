module m(input [3:0] i, output [3:0] o);
  assign o = i;
endmodule
module top #(parameter P = 3) (input [7:0] e, output [3:0] o);
  m u(e[P:0], o);
endmodule
