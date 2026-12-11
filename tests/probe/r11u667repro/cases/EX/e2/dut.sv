package pk; typedef struct packed { logic [2:0] a; logic b; } T; endpackage
module top(input logic s, input logic [2:0] x, output logic [2:0] a);
  pk::T st [2];
  always_comb a = st[s].a;
endmodule
