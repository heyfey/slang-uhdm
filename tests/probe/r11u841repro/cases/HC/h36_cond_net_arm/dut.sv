module m(input [7:0] a, output [7:0] o);
  assign o = a;
endmodule

module top(input [7:0] x, output [7:0] y);
  localparam P = 2;
  m u(.a((P > 1) ? x : 8'd0), .o(y));
endmodule
