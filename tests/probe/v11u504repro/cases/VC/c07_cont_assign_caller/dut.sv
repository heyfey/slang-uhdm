// v11u504 VC/c07_cont_assign_caller: attack grid of pass 504.
package p;
  function int f (int a); return a + 1; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top(input int i, output int o); assign o = p::c(i) + p::f(i); endmodule
