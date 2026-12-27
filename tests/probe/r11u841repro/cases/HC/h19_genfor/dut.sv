module m(input [7:0] a, output [7:0] o);
  assign o = a;
endmodule

module top(input [7:0] x, output [7:0] y [3]);
  localparam P = 2;
  for (genvar i = 0; i < 3; i++) begin : g
    m u(.a(x & (P + 1)), .o(y[i]));
  end
endmodule
