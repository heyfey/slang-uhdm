module top(output int o);
  function automatic logic [31:0] f(int a, int b); return a - b; endfunction
  assign o = f(5, 3);
endmodule
