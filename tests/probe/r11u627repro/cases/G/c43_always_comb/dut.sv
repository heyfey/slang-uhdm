typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (input logic [7:0] i, output logic [7:0] o);
  T [3:0] x;
  always_comb begin
    x = '0;
    x[1].a = i;
  end
  assign o = x[1].a;
endmodule
