typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t, parameter int N = 4) (input logic [47:0] i, output logic o);
  T [3:0] x;
  T y;
  assign x = '0;
  assign y = x[1];
  assign o = y.op[0];
endmodule
