// § evalStmtSkipsDisplay784 verifier grid DV: the callee's body is `$monitor(a); return a;`
package q;
  function int f(int a); $monitor(a); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
