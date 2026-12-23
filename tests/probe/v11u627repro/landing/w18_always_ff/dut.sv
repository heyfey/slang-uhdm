typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (input logic clk, input T [3:0] i, output logic o);
  T [3:0] r;
  always_ff @(posedge clk) r <= i;
  assign o = r[3].a[7];
endmodule
