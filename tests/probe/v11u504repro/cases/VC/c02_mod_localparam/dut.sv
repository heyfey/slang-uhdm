// v11u504 VC/c02_mod_localparam: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
endpackage
module top; localparam int P = p::f(3); int r; initial r = P; endmodule
