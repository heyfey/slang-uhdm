typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (output T [3:0] p, q, r, input logic s);
  assign p = s ? '1 : '0;
  assign q = p;
  assign r = q;
endmodule
