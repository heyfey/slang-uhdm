// v11u504 VX/x36_add_nested_call_body: attack grid of pass 504.
package p;
  function int g (int b); return b; endfunction
  function int f (int a); return g(a) + 1; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
