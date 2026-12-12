package p;
  parameter int N = 2;
  typedef struct packed {logic v; logic [N-1:0] k;} s_t;
endpackage
module top import p::*; (input logic [1:0] i, output s_t [1:0] o);
  function automatic s_t [1:0] f(input logic [1:0] a);
    s_t [1:0] w;
    w = '0;
    w[a[0]].v = a[1];
    return w;
  endfunction
  assign o = f(i);
endmodule
