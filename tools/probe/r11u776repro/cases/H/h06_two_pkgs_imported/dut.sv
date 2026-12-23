package q;
  function automatic int f (int a, int b = 3); return a + b; endfunction
endpackage
package p;
  import q::*;
  function automatic int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
