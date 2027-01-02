module top();
  localparam D = 2;
  localparam int A [D:0] = '{30, 10, 0};
  localparam X = A[D];
endmodule
