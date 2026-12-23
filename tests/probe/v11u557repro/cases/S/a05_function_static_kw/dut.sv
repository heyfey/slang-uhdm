module top(output int y);
  function static int f(input int n);
    int t;
    t = n + 7;
    return t;
  endfunction
  assign y = f(5);
endmodule
