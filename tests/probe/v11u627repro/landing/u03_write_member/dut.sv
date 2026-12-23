typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t, parameter int N = 4) (input logic [47:0] i, output logic o);
  T [3:0] x;
  assign x[1].a = 8'h5;
  assign o = x[1].a[0];
endmodule
