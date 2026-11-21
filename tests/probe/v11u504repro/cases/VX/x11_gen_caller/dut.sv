// v11u504 VX/x11_gen_caller: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top; for (genvar g = 0; g < 2; g++) begin : gb int r; initial r = p::c(g); end endmodule
