typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (input logic clk, output logic [7:0] o);
  T [3:0] x;
  always_ff @(posedge clk) x <= '0;
  assign o = x[0].a;
endmodule
