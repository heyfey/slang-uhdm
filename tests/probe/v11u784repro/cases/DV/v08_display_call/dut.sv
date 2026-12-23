// § evalStmtSkipsDisplay784 verifier grid DV: the callee's body is `$display(h(a)); return a;` (a call as the argument)
package q;
  function int h(int b); return b + 1; endfunction
  function int f(int a); $display(h(a)); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
