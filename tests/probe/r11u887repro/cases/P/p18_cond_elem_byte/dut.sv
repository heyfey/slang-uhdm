module top();
  localparam T = 0;
  localparam logic [7:0] A [2:0] = T ? '{1, 2, 0} : '{30, 10, 0};
  localparam X = A[2];
endmodule
