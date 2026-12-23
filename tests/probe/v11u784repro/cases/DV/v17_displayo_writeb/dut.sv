// § evalStmtSkipsDisplay784 verifier grid DV: the callee's body is `$displayo(a); $writeb(a); $writeo(a); $displayb(a); return a;`
package q;
  function int f(int a); $displayo(a); $writeb(a); $writeo(a); $displayb(a); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
