package p;
  parameter int N = 2;
  typedef struct packed {logic v; logic [N-1:0] k;} s_t;
endpackage
module top import p::*; (input logic [1:0] i, output s_t [1:0] o);
  always_comb begin
    s_t w;
    w = '0;
    w.v = i[1];
    o[0] = w;
  end
endmodule
