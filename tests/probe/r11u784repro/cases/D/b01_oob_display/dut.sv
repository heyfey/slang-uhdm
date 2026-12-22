// pass 784 grid D: an out-of-body method returns a call of a package function whose body is `$display(a); return a;`
package q;
  function int f(int a); $display(a); return a; endfunction
  class C;
    extern function int g(int v);
  endclass
  function int C::g(int v); return f(v); endfunction
endpackage
module top;
endmodule
