// v11u504 VC/c03_pkg_param: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  parameter int P = f(3);
endpackage
module top; int r; initial r = p::P; endmodule
