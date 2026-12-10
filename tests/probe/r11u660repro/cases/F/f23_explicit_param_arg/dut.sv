module top(output int o);
  localparam int Q = 2;
  function automatic int f(int a, int b = Q); return a + b; endfunction
  assign o = f(1, Q);
endmodule
