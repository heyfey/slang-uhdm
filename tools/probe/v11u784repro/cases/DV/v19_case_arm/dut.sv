// pass 784 verifier grid DV: the callee's body is `case (a) 0: $display(a); endcase return a;`
package q;
  function int f(int a); case (a) 0: $display(a); endcase return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
