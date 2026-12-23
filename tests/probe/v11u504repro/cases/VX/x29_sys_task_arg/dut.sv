// v11u504 VX/x29_sys_task_arg: attack grid of pass 504.
package p;
  function int f (int a); return a - 1; endfunction
  function int c (int x); return $countones(f(x)) == $countones(x); endfunction
endpackage
module top; int r; initial r = p::c(1); endmodule
