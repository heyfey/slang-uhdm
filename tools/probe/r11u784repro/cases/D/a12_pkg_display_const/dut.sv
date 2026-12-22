// pass 784 grid D: a01 with a returned decimal literal (the shared-constant kind) in place of the formal
package q;
  function int f(int a); $display(a); return 3; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
