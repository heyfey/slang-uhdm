package pk; typedef struct packed { logic [2:0] a; logic b; } T; typedef struct packed { T [1:0] arr; } U; endpackage
module top(input logic s, input logic [2:0] x, output logic [2:0] a);
  pk::U u;
  always_comb a = u.arr[s].a;
endmodule
