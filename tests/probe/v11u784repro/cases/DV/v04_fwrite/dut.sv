// pass 784 verifier grid DV: the callee's body is `$fwrite(1, a); return a;`
package q;
  function int f(int a); $fwrite(1, a); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
