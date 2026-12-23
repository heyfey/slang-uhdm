package p;
  function automatic int c (int x); return f(x); endfunction
  function automatic int f (int x, int y = 3); return x + y; endfunction

endpackage
module top(input int a, output int z);
  assign z = p::c(a);
endmodule
