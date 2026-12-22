// § evalStmtSkipsDisplay784 verifier grid DV: the callee's body is `void'(h(a)); return a;` (the call stays)
package q;
  function int h(int b); return b + 1; endfunction
  function int f(int a); void'(h(a)); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
