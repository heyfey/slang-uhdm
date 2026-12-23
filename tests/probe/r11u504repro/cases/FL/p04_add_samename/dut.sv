// r11u504 FL: an add over the callee's formal, caller formal of the same name.
package p;
  function int f (int x); return x + 1; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
