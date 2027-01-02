module top();
  localparam T = 0;
  localparam Y = T ? 5 : 30;
  localparam int A [2:0] = T ? '{1, 2, 0} : '{Y, 10, 0};
  localparam X = A[2];
endmodule
