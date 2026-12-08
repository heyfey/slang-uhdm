typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
typedef struct packed { logic [2:0] k; logic v; } e_t;
module leaf #(parameter type T = d_t) (input T [3:0] p, q, output logic o);
  assign o = p[0][0] ^ q[0][0];
endmodule
module top (input logic [15:0] i, output logic o);
  leaf #(.T(e_t)) u (.p(i), .q(i), .o(o));
endmodule
