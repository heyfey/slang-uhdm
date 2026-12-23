// § evalStmtSkipsDisplay784 verifier grid DV: the display stands in the CALLER: g is `$display(v); return f(v);`, f is `return a;`
package q;
  function int f(int a); return a; endfunction
  function int g(int v); $display(v); return f(v); endfunction
endpackage
module top;
endmodule
