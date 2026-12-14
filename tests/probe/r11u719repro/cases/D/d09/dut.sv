package pk;
  typedef struct {
    real r;
    bit [31:0] data;
  } T;
  typedef T alias_t;
endpackage
module top;
  pk::alias_t v;
endmodule
