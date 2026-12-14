package pk;
  typedef struct {
    real r;
    bit [31:0] data;
  } T;
endpackage
nettype pk::T narrowTsum;
module top;
  narrowTsum net1;
endmodule
