module top();
  localparam T = 0;
  localparam int A [2:0] = T ? '{1, 2, 0} : '{30, 10, 0};
  logic [A[2]:0] v;
endmodule
