// v11u504 VK/k36_bit_ret: attack grid of pass 504.
package p;
  function bit [7:0] f (bit [7:0] a); return a + 1; endfunction
  function bit [7:0] c (bit [7:0] x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
