package pex;
  let sum2(x, y) = x + y;
endpackage
package q;
  import pex::*;
  class C;
    function int f(int a, int b);
      return sum2(a, b);
    endfunction
  endclass
endpackage
module top;
  import q::*;
  initial begin
    C c = new;
    $display("%0d", c.f(1, 2));
  end
endmodule
