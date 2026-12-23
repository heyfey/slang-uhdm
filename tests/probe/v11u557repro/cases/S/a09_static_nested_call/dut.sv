module top(output int y);
  function int g(input int n);
    int u;
    u = n * 2;
    return u;
  endfunction
  function automatic int f(input int n);
    int t;
    t = g(n) + 1;
    return t;
  endfunction
  assign y = f(4);
endmodule
