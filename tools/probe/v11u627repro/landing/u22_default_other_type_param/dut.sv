typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t, parameter type U = T) (output logic o);
  U [3:0] x;
  assign x = '0;
endmodule
