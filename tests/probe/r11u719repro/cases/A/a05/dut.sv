typedef struct {
  real r;
  bit [31:0] data;
} T;
nettype T narrowTsum;
module top;
  narrowTsum net1;
endmodule
