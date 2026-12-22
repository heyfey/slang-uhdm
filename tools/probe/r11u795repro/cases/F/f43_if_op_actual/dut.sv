module top(input int i, output int o);
  function automatic int f(int n);
    if (n > 1) return 7;
    return 5;
  endfunction
  assign o = f(1 + 1);
endmodule
