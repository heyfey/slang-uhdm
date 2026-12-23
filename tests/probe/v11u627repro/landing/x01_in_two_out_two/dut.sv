typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (input T [3:0] i, j, output T [3:0] q, r);
  assign q = i;
  assign r = j;
endmodule
