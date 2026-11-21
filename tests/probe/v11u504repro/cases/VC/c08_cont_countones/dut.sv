// v11u504 VC/c08_cont_countones: attack grid of pass 504.
package p;
  function int f (int a); return a - 1; endfunction
endpackage
module top(input int i, output int o); assign o = $countones(p::f(i)) + 1; endmodule
