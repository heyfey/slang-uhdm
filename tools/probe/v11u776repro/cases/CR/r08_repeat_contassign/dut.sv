package p;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  function automatic int c (int x);
    repeat (2) return f(x);
    return 0;
  endfunction
endpackage
module top(input int a, output int z);
  assign z = p::c(a);
endmodule
