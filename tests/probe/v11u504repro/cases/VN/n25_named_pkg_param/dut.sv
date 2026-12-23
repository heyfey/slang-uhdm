// v11u504 VN/n25_named_pkg_param: attack grid of pass 504.
package p;
  function int f (int a, int b); return a - b; endfunction
  parameter int P = f(.b(1), .a(5));
endpackage
module top; int r; initial r = p::P; endmodule
