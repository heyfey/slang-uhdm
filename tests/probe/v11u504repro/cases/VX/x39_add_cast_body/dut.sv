// v11u504 VX/x39_add_cast_body: attack grid of pass 504.
package p;
  function int f (int a); return int'(a) + 1; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
