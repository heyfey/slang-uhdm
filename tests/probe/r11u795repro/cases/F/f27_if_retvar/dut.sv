module top(output int o);
  function automatic int f(int n);
    f = 5;
    if (n > 1) f = 7;
  endfunction
  assign o = f(2);
endmodule
