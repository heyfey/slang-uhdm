// v11u502 VI: a single-statement body: return.
module top;
  function int f;
    input int x;
    int a = x + 1;
    return a;
  endfunction
  int r;
  initial r = f(1);
endmodule
