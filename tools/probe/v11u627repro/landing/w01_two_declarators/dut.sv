typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (output logic o);
  T [3:0] x, y;
  assign x = '0;
  assign y = '1;
endmodule
