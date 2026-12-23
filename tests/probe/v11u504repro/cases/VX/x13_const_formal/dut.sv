// v11u504 VX/x13_const_formal: attack grid of pass 504.
package p;
  function automatic int f (const ref int a); return a + 1; endfunction
  function automatic int c (ref int x); return f(x); endfunction
endpackage
module top; int r, s; initial r = p::c(s); endmodule
