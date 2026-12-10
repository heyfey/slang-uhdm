module top(output int o);
  function automatic logic [7:0] f(int a, int b); return a - b; endfunction
  assign o = f(3, 5);
endmodule
