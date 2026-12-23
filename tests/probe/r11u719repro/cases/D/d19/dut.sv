typedef struct {
  real r;
  bit [31:0] data;
} T;
nettype T narrowTsum;
module top;
  narrowTsum a, b;
  assign a = '{1.0, 3};
endmodule
