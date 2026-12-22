module top(output int o);
  function automatic int g(int a);
    return a;
  endfunction
  function automatic int f(int n);
    if (g(n) > 1) return 7;
    return 5;
  endfunction
  assign o = f(2);
endmodule
