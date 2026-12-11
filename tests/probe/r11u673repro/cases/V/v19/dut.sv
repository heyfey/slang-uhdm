package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
  typedef enum logic [1:0] { E0, E1 } E;
endpackage
import p::*;
interface ifc;
  S [1:0] w;
  function automatic void f2(output S [1:0] y);
    y = '0;
  endfunction
endinterface
module top(output S [1:0] o);
  ifc u();
  always_comb u.f2(o);
endmodule
