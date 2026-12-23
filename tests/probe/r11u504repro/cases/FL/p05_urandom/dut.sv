// r11u504 FL control: a no-argument $urandom callee (formal-free result).
package p;
  function int f (int a); return $urandom(); endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
