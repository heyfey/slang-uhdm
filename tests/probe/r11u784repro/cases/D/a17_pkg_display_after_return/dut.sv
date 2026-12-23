// pass 784 grid D: a01 with the `$display` written after the return
package q;
  function int f(int a); return a; $display(a); endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
