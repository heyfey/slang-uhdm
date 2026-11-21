// r11u504 FL control: a returned formal whose actual has another name.
package p;
  function int f (int a); return a; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
