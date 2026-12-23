// v11u504 VK/k44_param_operand: attack grid of pass 504.
package p;
  parameter int P = 3;
  function int f (int a); return a + P; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
