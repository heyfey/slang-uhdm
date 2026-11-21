// v11u504 VK/k37_logic_ret: attack grid of pass 504.
package p;
  function logic [7:0] f (logic [7:0] a); return a + 1; endfunction
  function logic [7:0] c (logic [7:0] x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
