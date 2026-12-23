typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module leaf #(parameter type T = d_t) (input T [3:0] p, q, r, output logic o);
  assign o = p[0].op[0] ^ q[0].op[0] ^ r[0].op[0];
endmodule
module top (input logic [47:0] i, output logic o);
  leaf u (.p(i), .q(i), .r(i), .o(o));
endmodule
