// v11u502 VI: a single-statement body: while loop.
module top;
  function int f;
    input int x;
    int n = x;
    while (n > 0) n--;
  endfunction
  int r;
  initial r = f(3);
endmodule
