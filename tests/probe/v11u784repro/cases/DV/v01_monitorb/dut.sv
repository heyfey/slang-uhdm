// § evalStmtSkipsDisplay784 verifier grid DV: the callee's body is `$monitorb(a); return a;` (a display-family name the evaluator does not list: the call stays)
package q;
  function int f(int a); $monitorb(a); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
