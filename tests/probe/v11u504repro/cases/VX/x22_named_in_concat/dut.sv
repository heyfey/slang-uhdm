// v11u504 VX/x22_named_in_concat: attack grid of pass 504.
package p;
  function bit [7:0] f (bit [7:0] a, bit [7:0] b); return a - b; endfunction
  function bit [15:0] c (bit [7:0] x, bit [7:0] y); return {f(.b(y), .a(x)), x}; endfunction
endpackage
module top; bit [15:0] r; initial r = p::c(1, 2); endmodule
