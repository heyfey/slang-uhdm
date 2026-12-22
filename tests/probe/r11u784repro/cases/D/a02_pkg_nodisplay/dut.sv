// pass 784 grid D: control of a01 without the `$display` statement
package q;
  function int f(int a); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
