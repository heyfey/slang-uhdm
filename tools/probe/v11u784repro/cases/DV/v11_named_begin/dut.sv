// pass 784 verifier grid DV: the callee's body is `begin : b $display(a); end return a;` (the display in a named block)
package q;
  function int f(int a); begin : b $display(a); end return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
