// pass 784 grid D: control of a12 without the `$display` statement
package q;
  function int f(int a); return 3; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
