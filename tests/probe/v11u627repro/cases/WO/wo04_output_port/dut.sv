typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (output T [3:0] q);
  assign q = '0;
endmodule
