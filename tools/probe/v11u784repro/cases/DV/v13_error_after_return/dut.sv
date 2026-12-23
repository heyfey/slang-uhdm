// pass 784 verifier grid DV: the callee's body is `return a; $error("x");` (a stopping task after the return)
package q;
  function int f(int a); return a; $error("x"); endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
