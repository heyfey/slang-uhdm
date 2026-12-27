package pk;
  localparam Q = 2;
endpackage

module m(input [7:0] a, output [7:0] o);
  assign o = a;
endmodule

module top(input [7:0] x, output [7:0] y);
  m u(.a(x & (pk::Q + 1)), .o(y));
endmodule
