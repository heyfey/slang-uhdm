typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (input d_t i, output logic [7:0] o);
  T [1:0] x;
  assign x = {i, i};
  assign o = x[0].a;
endmodule
