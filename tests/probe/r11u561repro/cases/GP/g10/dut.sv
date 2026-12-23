// C::new inside a package function with an argument
package pk;
  class B; int s = 2; endclass
  class C extends B; function new(int v); s = v; endfunction endclass
  function automatic B mk(int k);
    B o;
    o = C::new(k + 1);
    return o;
  endfunction
endpackage
module top();
  initial $display(pk::mk(2).s);
endmodule
