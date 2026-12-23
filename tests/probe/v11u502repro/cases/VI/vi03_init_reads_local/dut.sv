// v11u502 VI: initialisers reading an earlier local, multi-statement body without begin.
module top;
  function automatic int f;
    input int a;
    int x = 2;
    int y = x * 3;
    int z;
    z = y + a;
    return z;
  endfunction
  int r;
  initial r = f(1);
endmodule
