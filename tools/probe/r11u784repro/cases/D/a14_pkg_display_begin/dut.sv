// pass 784 grid D: a01 with the body written in a begin-end block
package q;
  function int f(int a); begin $display(a); return a; end endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
