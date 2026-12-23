typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (input logic [47:0] i, output logic o);
  T [3:0] x = '{default:'0};
  assign o = x[0].op[0];
endmodule
