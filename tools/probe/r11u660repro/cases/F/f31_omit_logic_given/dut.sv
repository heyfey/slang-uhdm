module top(output int o);
  function automatic int f(logic [31:0] a, int b = 2); return a + b; endfunction
  assign o = f(1);
endmodule
