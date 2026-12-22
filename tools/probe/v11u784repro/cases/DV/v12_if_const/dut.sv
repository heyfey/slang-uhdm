// pass 784 verifier grid DV: the callee's body is `if (1) $display(a); return a;` (a constant condition)
package q;
  function int f(int a); if (1) $display(a); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
