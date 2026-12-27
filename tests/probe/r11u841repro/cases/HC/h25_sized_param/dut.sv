module m(input [7:0] a, output [7:0] o);
  assign o = a;
endmodule

module top(input [7:0] x, output [7:0] y);
  localparam [3:0] P = 4'd2;
  m u(.a(x & (P - 1)), .o(y));
endmodule
