typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t, parameter int N = 4) (input logic [47:0] i, output logic o);
  T [3:0] x;
  T [3:0] y;
  assign x = '0;
  assign y = x;
  assign o = y[0].op[0];
endmodule
