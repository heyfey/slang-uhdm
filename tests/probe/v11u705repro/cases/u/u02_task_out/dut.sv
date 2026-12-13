package p;
  parameter int N = 2;
  typedef struct packed { logic a; logic b; } s_t;
  task automatic t(input logic [3:0] x, output s_t [N-1:0] y);
    y = x;
  endtask
endpackage
module top (input logic [3:0] i, output logic [3:0] o);
  always_comb p::t(i, o);
endmodule
