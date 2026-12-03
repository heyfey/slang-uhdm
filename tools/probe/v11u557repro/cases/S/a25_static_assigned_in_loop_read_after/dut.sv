module top(output int y);
  function int f(input int a);
    int t;
    for (int i = 0; i < a; i++) t = i;
    return t;
  endfunction
  assign y = f(3);
endmodule
