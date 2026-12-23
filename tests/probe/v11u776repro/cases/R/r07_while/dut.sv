package p;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  function automatic int c (int x);
    while (x > 0) return f(x);
    return 0;
  endfunction
endpackage
module top(input int a, output int z);
  assign z = a;
endmodule
