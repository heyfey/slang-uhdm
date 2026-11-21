// v11u502 VI: a single-statement body: if-else.
module top;
  function int f;
    input int x;
    int a = 3;
    if (x > a) f = x; else f = a;
  endfunction
  int r;
  initial r = f(1);
endmodule
