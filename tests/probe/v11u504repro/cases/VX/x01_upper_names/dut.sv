// v11u504 VX/x01_upper_names: attack grid of pass 504.
package p;
  function int ADDER (int VALUE); return VALUE + 1; endfunction
  function int c (int IN_V); return ADDER(IN_V); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
