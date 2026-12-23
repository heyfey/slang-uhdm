// pass 784 grid D: a01 with two `$display` statements before the return
package q;
  function int f(int a); $display(a); $display("y"); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
