// pass 784 verifier grid DV: the callee's body is `$stop; return a;`
package q;
  function int f(int a); $stop; return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
