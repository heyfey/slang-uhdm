package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
  typedef enum logic [1:0] { E0, E1 } E;
endpackage
import p::*;
class C;
  function void f2(output S [1:0] y);
    y = '0;
  endfunction
endclass
module top(output S [1:0] o);
  initial begin C c; c = new; c.f2(o); end
endmodule
