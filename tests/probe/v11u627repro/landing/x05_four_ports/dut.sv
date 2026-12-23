typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (input T [3:0] a, b, c, d, output logic o);
  assign o = a[0].op[0] ^ b[0].op[0] ^ c[0].op[0] ^ d[0].op[0];
endmodule
