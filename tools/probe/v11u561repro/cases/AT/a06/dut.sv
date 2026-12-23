// typedef'd class name and an imported package class
package pk;
  class B; int s = 2; endclass
  class C extends B; function new(int v); s = v; endfunction endclass
endpackage
import pk::*;
typedef C CT;
module top();
  B o, p;
  initial begin
    o = CT::new(1);
    p = C::new(2);
    $display(o.s, p.s);
  end
endmodule
