// § evalStmtSkipsDisplay784 verifier grid DV: the callee's body is `$writeh(a); return a;`
package q;
  function int f(int a); $writeh(a); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
