package p;
  function automatic int f (int a, int b = 3); return a + b; endfunction
endpackage
module top; int r; initial r = p::f(1); endmodule
