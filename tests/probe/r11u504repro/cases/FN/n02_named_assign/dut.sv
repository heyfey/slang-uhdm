// r11u504 FN control: the named call as an assignment (EvalFuncNamed shape), not a return.
package p;
  function int f (int a, int b); return a - b; endfunction
  function int c (int x, int y); c = f(.b(y), .a(x)); endfunction
endpackage
module top; int r; initial r = p::c(1, 2); endmodule
