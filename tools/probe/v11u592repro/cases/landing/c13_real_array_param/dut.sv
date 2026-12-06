module top;
  localparam real A [2] = '{1, 2};
  real x;
  initial x = A[0] + A[1];
endmodule
