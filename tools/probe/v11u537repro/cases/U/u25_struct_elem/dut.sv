module top #(parameter int R = 3) (input logic [3:0] a, output logic [3:0] o);
  typedef struct packed { logic [3:0] f; } s_t;
  s_t m [R:0];
  assign m[0].f = a;
  assign o = m[0].f;
endmodule
