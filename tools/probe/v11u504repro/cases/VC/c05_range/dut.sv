// v11u504 VC/c05_range: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
endpackage
module top; logic [p::f(3):0] w; endmodule
