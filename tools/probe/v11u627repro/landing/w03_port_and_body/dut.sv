typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (input T [3:0] i, output T [3:0] q);
  T [3:0] x;
  assign x = i;
  assign q = x;
endmodule
