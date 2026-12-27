module m(input [7:0] a, output [7:0] o);
  assign o = a;
endmodule

module top(input [7:0] x, output [7:0] y);
  if (1) begin : g
    localparam Q = 2;
    m u(.a(x & (Q + 1)), .o(y));
  end
endmodule
