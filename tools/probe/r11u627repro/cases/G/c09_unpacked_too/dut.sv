typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (output logic [7:0] o);
  T [1:0] x [2];
  assign x[0] = '0;
  assign o = x[0][0].a;
endmodule
