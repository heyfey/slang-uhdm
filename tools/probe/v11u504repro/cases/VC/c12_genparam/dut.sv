// v11u504 VC/c12_genparam: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
endpackage
module top; for (genvar g = 0; g < 2; g++) begin : gb localparam int L = p::f(g); end endmodule
