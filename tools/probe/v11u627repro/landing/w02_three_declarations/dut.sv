typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (output logic o);
  T [3:0] x;
  T [1:0] y;
  T [3:0] z;
  assign x = '0;
  assign y = '0;
  assign z = '1;
endmodule
