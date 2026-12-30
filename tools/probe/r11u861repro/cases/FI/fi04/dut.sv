module top;
  function int f(int n);
    int i, s;
    for (; i < n; i++) s += i;
    return s;
  endfunction
  int x;
  initial x = f(3);
endmodule
