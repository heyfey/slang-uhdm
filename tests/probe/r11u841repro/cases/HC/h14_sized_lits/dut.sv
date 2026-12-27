module m(input [7:0] a, output [7:0] o);
  assign o = a;
endmodule

module top(input [7:0] x, output [7:0] y);
  localparam P = 2;
  m u(.a(x + (4'd3 + 4'd2)), .o(y));
endmodule
