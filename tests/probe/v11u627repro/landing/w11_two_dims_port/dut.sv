typedef struct packed {
  logic [3:0] op;
  logic [7:0] a;
} d_t;
module top #(parameter type T = d_t) (output T [1:0][2:0] q);
  assign q = '0;
endmodule
