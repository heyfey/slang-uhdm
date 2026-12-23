// a scoped parameterized class name pk::C#(3)::new(1)
package pk;
  class B; int s = 2; endclass
  class C #(int T = 1) extends B; function new(int v); s = T + v; endfunction endclass
endpackage
module top();
  pk::B o;
  initial begin
    o = pk::C#(3)::new(1);
    $display(o.s);
  end
endmodule
