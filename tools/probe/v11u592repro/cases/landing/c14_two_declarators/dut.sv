module top;
  localparam real R = 5, S = 6;
  parameter realtime T = 7, U = 8;
  real x;
  initial x = R + S + T + U;
endmodule
