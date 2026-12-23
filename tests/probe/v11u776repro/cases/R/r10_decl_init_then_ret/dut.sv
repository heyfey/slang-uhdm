package p;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  function automatic int c (int x);
    int t = f(x);
    return f(x) + t;
  endfunction
endpackage
module top(input int a, output int z);
  assign z = a;
endmodule
