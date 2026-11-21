// v11u504 VN/n24_named_module_cont: attack grid of pass 504.
package p;
  function int f (int a, int b); return a - b; endfunction
endpackage
module top(input int i, j, output int o); assign o = p::f(.b(j), .a(i)); endmodule
