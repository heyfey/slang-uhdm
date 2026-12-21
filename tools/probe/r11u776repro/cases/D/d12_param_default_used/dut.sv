module top(input int a, output int z);
  localparam int K = 2;
  function automatic int f(int x, int y = K); return x * y; endfunction
  assign z = f(a);
endmodule
