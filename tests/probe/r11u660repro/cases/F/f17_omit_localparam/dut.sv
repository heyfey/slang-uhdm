module top(output int o);
  function automatic int f(int a, int b = 2); return a + b; endfunction
  localparam int G = f(1);
  assign o = G;
endmodule
