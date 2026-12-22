// § evalStmtSkipsDisplay784 verifier grid DV: the callee's body is `$display; return a;` (no arguments)
package q;
  function int f(int a); $display; return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
