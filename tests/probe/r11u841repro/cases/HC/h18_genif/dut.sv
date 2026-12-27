module m(input [7:0] a, output [7:0] o);
  assign o = a;
endmodule

module top(input [7:0] x, output [7:0] y);
  localparam P = 2;
  if (P > 1) begin : g
    m u(.a(x & (P + 1)), .o(y));
  end
endmodule
