// r11u504 FL: a package add callee used by a package caller reached from a continuous assign.
package p;
  function int f (int a); return a + 1; endfunction
  function int c (int x); return f(x); endfunction
endpackage
module top(input int i, output int o); assign o = p::c(i); endmodule
