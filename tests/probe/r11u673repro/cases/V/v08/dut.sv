package p;
  typedef struct packed { logic a; logic [1:0] b; } S;
  typedef enum logic [1:0] { E0, E1 } E;
endpackage
package q;
  import p::*;
  function automatic void f2(output S [1:0] y);
    y = '0;
  endfunction
endpackage
module top(output p::S [1:0] o);
  always_comb q::f2(o);
endmodule
