typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (input T [1:0][2:0] x, output logic [7:0] o);
  assign o = x[0][0].a;
endmodule
