module m(input [63:0] i, output [63:0] o);
  assign o = i;
endmodule
module top(output [63:0] o);
  localparam A = 8'd3;
  m u(.i(A << 4), .o(o));
endmodule
