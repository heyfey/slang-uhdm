module top(output int y);
  function int f(input int n);
    int t;
    t = n + 7;
    f = t;
  endfunction
  assign y = f(5);
endmodule
