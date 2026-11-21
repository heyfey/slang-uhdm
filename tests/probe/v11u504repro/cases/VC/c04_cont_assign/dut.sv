// v11u504 VC/c04_cont_assign: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
endpackage
module top(input int i, output int o); assign o = p::f(i); endmodule
