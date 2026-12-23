// pk::C::new: a package-scoped class name
package pk;
  class B; int s = 2; endclass
  class C extends B; function new(int v); s = v; endfunction endclass
endpackage
module top();
  pk::B o;
  initial begin
    o = pk::C::new(7);
    $display(o.s);
  end
endmodule
