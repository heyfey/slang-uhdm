module top();
  localparam T = 1;
  localparam int A [2:0] = T ? '{30, 10, 0} : '{1, 2, 0};
  localparam X = A[2];
endmodule
