// v11u504 VX/x26_sys_iface_caller: attack grid of pass 504.
package p;
  function int f (int a); return a - 1; endfunction
  function int c (int x); return $countones(f(x)); endfunction
endpackage
interface I; int r; initial r = p::c(1); endinterface
module top; I i(); endmodule
