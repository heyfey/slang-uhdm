module top();
  localparam T = 0;
  localparam int A [2:0] = T ? '{1, 2, 0} : '{8'd30, 10, 0};
  localparam X = A[2];
endmodule
