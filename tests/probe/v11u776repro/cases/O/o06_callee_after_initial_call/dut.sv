package p;
  function automatic int c (int x); return f(x); endfunction
  function automatic int f (int x, int y = 3); return x + y; endfunction
endpackage
module top(output int z);
  initial z = p::c(1);
endmodule
