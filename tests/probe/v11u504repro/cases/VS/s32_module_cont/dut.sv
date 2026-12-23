// v11u504 VS/s32_module_cont: attack grid of pass 504.
package p;
  function int f (int a); return a - 1; endfunction
endpackage
module top(input int i, output int o); assign o = $countones(p::f(i)); endmodule
