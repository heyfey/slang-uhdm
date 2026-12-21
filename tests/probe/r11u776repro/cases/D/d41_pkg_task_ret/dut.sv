package p;
  function automatic int f (int a, int b = 3); return a + b; endfunction
  function automatic void c (int x); void'(f(x)); endfunction
endpackage
module top; initial p::c(1); endmodule
