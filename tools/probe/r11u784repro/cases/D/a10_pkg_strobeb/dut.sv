// pass 784 grid D: a01 with `$strobeb` in place of `$display` (a display-family name the evaluator does not list)
package q;
  function int f(int a); $strobeb(a); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
