typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (output logic [7:0] o);
  typedef struct packed { T [1:0] m; } s_t;
  s_t v;
  assign v = '0;
  assign o = v.m[0].a;
endmodule
