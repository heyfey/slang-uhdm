typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t, parameter int N = 4) (input T [N-1:0] i, output logic o);
  assign o = i[0].op[0];
endmodule
