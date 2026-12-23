// v11u504 VX/x16_typedef_formal: attack grid of pass 504.
package p;
  typedef logic [7:0] byte_t;
  function byte_t f (byte_t a); return a + 1; endfunction
  function byte_t c (byte_t x); return f(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
