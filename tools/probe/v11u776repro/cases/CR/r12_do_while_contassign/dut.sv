package p;
  function automatic int f (int x, int y = 3); return x + y; endfunction
  function automatic int c (int x);
    do return f(x); while (0);
  endfunction
endpackage
module top(input int a, output int z);
  assign z = p::c(a);
endmodule
