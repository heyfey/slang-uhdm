// pass 784 grid D: b01 with `$error` in place of `$display`
package q;
  function int f(int a); $error(a); return a; endfunction
  class C;
    extern function int g(int v);
  endclass
  function int C::g(int v); return f(v); endfunction
endpackage
module top;
endmodule
