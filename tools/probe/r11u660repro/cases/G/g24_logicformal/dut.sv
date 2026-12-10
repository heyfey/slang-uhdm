module top(output int o);
  function automatic int f(logic [7:0] a, int b); return a + b; endfunction
  assign o = f(1, 3);
endmodule
