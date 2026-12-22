// § evalStmtSkipsDisplay784 verifier grid DV: the callee's body is `vf(a); return a;` (a void function call statement: the call stays)
package q;
  function void vf(int b); endfunction
  function int f(int a); vf(a); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
