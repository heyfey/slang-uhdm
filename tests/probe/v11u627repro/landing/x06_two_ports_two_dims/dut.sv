typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (input T [1:0][2:0] i, j, output logic o);
  assign o = i[0][0].op[0] ^ j[0][0].op[0];
endmodule
