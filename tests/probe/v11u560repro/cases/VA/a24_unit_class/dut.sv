package p;
  int a;
  logic [3:0] b;
  string s;
endpackage
import p::*;
class K;
  function int get(); return a + b; endfunction
endclass
module top;
  K k;
  initial begin k = new; s = "x"; end
endmodule
