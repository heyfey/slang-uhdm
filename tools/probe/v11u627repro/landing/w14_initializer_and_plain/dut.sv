typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (output logic o);
  T [3:0] x = '0;
  T [3:0] y;
  assign y = '0;
  assign o = x[0].op[0] ^ y[0].op[0];
endmodule
