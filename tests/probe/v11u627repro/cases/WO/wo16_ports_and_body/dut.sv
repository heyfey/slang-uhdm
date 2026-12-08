typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (input T [3:0] i, j, output logic o);
  T [3:0] x;
  assign x = i;
  assign o = x[0].a[0] ^ j[1].op[0];
endmodule
