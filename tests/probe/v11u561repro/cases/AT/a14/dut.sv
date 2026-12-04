// package function and a module both naming pk::C through import and scope
package pk;
  class B; int s = 2; endclass
  class C #(int W = 1) extends B; function new(int v); s = v + W; endfunction endclass
endpackage
module top();
  import pk::*;
  B o, p;
  initial begin
    o = pk::C#(.W(2))::new(1);
    p = C#(3)::new(2);
  end
endmodule
