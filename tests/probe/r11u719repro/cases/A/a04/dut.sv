class Base #(parameter p = 1);
  typedef struct {
    real r;
    bit [p-1:0] data;
  } T;
endclass
typedef Base#(32) MyBaseT;
nettype MyBaseT::T narrowTsum;
module top;
  narrowTsum net1;
endmodule
