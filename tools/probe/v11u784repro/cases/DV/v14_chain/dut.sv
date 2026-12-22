// pass 784 verifier grid DV: the display stands in the callee of the callee: g returns f(v), f returns h(a), h is `$display(b); return b;`
package q;
  function int h(int b); $display(b); return b; endfunction
  function int f(int a); return h(a); endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
