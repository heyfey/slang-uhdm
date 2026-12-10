module top(output int o);
  function automatic int f(int a, logic [31:0] b = 2); return a + b; endfunction
  assign o = f(1);
endmodule
