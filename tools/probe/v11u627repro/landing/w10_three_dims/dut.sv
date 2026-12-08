typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (output logic o);
  T [1:0][2:0][1:0] x;
  assign x = '0;
endmodule
