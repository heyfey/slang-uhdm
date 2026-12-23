module top(input int x, output int y);
  function int f(input int n);
    int t;
    t = n + 1;
    return t;
  endfunction
  assign y = f(x);
endmodule
