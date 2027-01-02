module top();
  function automatic int f(int a); return a + 1; endfunction
  localparam Y = 4;
  localparam W = 2;
  localparam int A [2:0] = '{$clog2(Y), 10, 0};
  localparam X = A[2];
endmodule
