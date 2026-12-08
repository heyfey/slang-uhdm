typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t, parameter int N = 4) (output logic [7:0] o);
  T [N-1:0] x;
  assign x = '0;
  assign o = x[0].a;
endmodule
