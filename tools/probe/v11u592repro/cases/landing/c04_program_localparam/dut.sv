program p;
  localparam real R = 6;
  localparam realtime T = 12;
  real x;
  initial x = R + T;
endprogram
module top;
  p u();
endmodule
