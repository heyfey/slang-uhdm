// r11u504 FL: an add callee reached through a wildcard import (the clone listing).
package q;
  function int f (int a); return a + 1; endfunction
endpackage
package p;
  import q::*;
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
