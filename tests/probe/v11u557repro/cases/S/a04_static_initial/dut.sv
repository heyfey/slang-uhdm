module top;
  int x;
  function int f(input int n);
    int t;
    t = n * 3;
    return t;
  endfunction
  initial x = f(2);
endmodule
