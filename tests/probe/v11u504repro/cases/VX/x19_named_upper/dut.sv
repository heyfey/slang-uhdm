// v11u504 VX/x19_named_upper: attack grid of pass 504.
package p;
  function int F (int A, int B); return A - B; endfunction
  function int C (int X, int Y); return F(.B(Y), .A(X)); endfunction
endpackage
module top; int r; initial r = p::C(1, 2); endmodule
