package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
endpackage
import p::*;
class K;
  static function void f2(output S [1:0] y);
    y = '0;
  endfunction
endclass
module top(output S [1:0] o);
  always_comb K::f2(o);
endmodule
