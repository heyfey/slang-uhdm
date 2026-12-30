module m (output [3:0] o);
  localparam C = 0;
  localparam T = 9;
  assign o = C ? 2 : T;
endmodule
module top (output [3:0] a, output [3:0] b);
  m u1(.o(a));
  m u2(.o(b));
endmodule
