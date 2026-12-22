// § evalStmtSkipsDisplay784 verifier grid DV: the callee's body is `$display(a++); return a;` (an argument with a side effect)
package q;
  function int f(int a); $display(a++); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
