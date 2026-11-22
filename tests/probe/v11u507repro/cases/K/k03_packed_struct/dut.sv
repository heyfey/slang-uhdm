package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } ps_t;
  function automatic int f;
    input int a;
    ps_t v = '{1, 2};
    f = a;
  endfunction
endpackage
package q;
  import p::*;
endpackage
module top; endmodule
