// r11u504 FL: a returned formal through a wildcard import, the actual named like the formal.
package q;
  function int f (int a); return a; endfunction
endpackage
package p;
  import q::*;
  function int c (int a); return f(a); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
