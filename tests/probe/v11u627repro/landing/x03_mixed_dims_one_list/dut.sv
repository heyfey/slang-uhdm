typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (input T [3:0] i, j, input T [1:0] k, output logic o);
  assign o = i[0].op[0] ^ j[0].op[0] ^ k[0].op[0];
endmodule
