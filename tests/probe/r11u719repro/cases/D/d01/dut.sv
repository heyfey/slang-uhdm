package pk;
  typedef struct {
    real r;
    bit [31:0] data;
  } T;
endpackage
typedef pk::T alias_t;
module top;
  alias_t v;
endmodule
