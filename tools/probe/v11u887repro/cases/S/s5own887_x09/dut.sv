module top();
  function automatic int f(int a); return a + 1; endfunction
  localparam Y = 4;
  localparam W = 2;
  localparam T = 0;
  localparam int A [2:0] = T ? '{1, 2, 0} : '{$clog2(Y), 10, 0};
  localparam X = A[2];
endmodule
