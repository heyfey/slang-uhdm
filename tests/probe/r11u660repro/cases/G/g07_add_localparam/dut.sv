module top(output int o);
  function automatic int f(int a, int b); return a + b; endfunction
  localparam int P = 1;
  assign o = f(P, 3);
endmodule
