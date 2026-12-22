// pass 784 grid D: a01 with `$fatal` in place of `$display`
package q;
  function int f(int a); $fatal(1, a); return a; endfunction
  function int g(int v); return f(v); endfunction
endpackage
module top;
endmodule
