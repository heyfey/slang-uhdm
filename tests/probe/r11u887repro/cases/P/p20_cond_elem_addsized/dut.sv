module top();
  localparam T = 0;
  localparam [7:0] Y = 10;
  localparam [7:0] Z = 20;
  localparam int A [2:0] = T ? '{1, 2, 0} : '{Y + Z, 10, 0};
  localparam X = A[2];
endmodule
