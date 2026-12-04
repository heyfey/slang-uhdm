// typedef of a specialization and a package typedef reached by scope
package pk;
  class B; int s = 2; endclass
  class C #(int W = 1) extends B; function new(int v); s = v + W; endfunction endclass
  typedef C#(5) C5;
endpackage
module top();
  pk::B o, p;
  initial begin
    o = pk::C5::new(1);
    p = pk::C#(pk::C5::W)::new(2);
  end
endmodule
