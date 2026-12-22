// pass 784 grid D: a01 with the `$display` under an if
package q;
  function int f(int a); if (a > 0) $display(a); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
