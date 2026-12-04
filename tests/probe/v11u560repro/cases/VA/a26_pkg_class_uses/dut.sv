package p;
  int a;
  logic [3:0] b;
  class C;
    function int get(); return a + b; endfunction
  endclass
endpackage
import p::*;
module top;
  C c;
  int r;
  initial begin c = new; r = c.get(); end
endmodule
