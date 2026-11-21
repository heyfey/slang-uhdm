// v11u504 VN/n29_named_task_ctx: attack grid of pass 504.
package p;
  function int f (int a, int b); return a - b; endfunction
  task t (int x, int y, output int o); o = f(.b(y), .a(x)); endtask
endpackage
module top; int r; initial p::t(1, 2, r); endmodule
