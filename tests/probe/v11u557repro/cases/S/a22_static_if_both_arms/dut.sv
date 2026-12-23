module top(output int y);
  function int f(input int a);
    int t;
    if (a > 2) t = 5; else t = 6;
    return t + a;
  endfunction
  assign y = f(3);
endmodule
