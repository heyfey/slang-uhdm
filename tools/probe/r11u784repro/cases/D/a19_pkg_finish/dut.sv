// pass 784 grid D: a01 with `$finish` (a system task of another kind) in place of `$display`
package q;
  function int f(int a); $finish; return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
