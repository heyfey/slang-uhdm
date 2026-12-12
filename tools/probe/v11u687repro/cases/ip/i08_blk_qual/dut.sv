package p;
  parameter int N = 2;
  typedef struct packed {logic v; logic [N-1:0] k;} s_t;
endpackage
module top import p::*; (input logic [1:0] i, output s_t [1:0] o);
  always_comb begin
    p::s_t [1:0] w;
    w = '0;
    w[i[0]].v = i[1];
    o = w;
  end
endmodule
