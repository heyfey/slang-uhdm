module top(input int i, output int o);
  function automatic int f(int a);
    return 5;
  endfunction
  assign o = f(i);
endmodule
