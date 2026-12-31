module top;
  function automatic int f(int i);
    int a;
`include "fl.vh"
    int c;
    a = i; b = a; c = b;
    return c;
  endfunction
  int r;
  initial r = f(1);
endmodule
