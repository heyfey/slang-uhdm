class Base;
  typedef struct {
    real r;
    bit [31:0] data;
  } T;
endclass
nettype Base::T narrowTsum;
module top;
  narrowTsum net1;
endmodule
