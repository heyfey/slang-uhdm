module m (output [63:0] o);
  parameter A = 8'd1;
  localparam P = A << 2;
  assign o = P;
endmodule
module top(output [63:0] o);
  m u(.o(o));
endmodule
