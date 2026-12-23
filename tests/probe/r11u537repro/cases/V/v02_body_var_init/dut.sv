module top(output int o);
  function automatic int bar(int a);
    return a + 1;
  endfunction
  int w = bar(4);
  assign o = w;
endmodule
