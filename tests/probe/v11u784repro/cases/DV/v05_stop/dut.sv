// § evalStmtSkipsDisplay784 verifier grid DV: the callee's body is `$stop; return a;` (the call stays)
package q;
  function int f(int a); $stop; return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
