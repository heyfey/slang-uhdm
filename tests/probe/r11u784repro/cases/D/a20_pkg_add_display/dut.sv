// pass 784 grid D: a01 with the add body `return a + 1;` (golden keeps an add over a formal, § retAddKeepsCallFormalLeak504)
package q;
  function int f(int a); $display(a); return a + 1; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
