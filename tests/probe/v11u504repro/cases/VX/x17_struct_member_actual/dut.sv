// v11u504 VX/x17_struct_member_actual: attack grid of pass 504.
package p;
  typedef struct packed { logic [7:0] lo; } s_t;
  function int f (int a); return a + 1; endfunction
  function int c (s_t x); return f(x.lo); endfunction
endpackage
module top; int r; initial r = p::c('0); endmodule
