// r11u504 FS control: the call under $countones in a package function, not the top return (an if arm).
package p;
  function int f (int a); return a - 1; endfunction
  function int c (int x); if (x) return $countones(f(x)); return 0; endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
