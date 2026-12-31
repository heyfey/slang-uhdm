module top;
  localparam N = 2;
  localparam int A [N:0] = '{10 + 20, 20, 0};
  localparam B1 = A[N];
  localparam B2 = A[0];
endmodule
