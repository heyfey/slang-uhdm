class Base;
  typedef struct {
    real r;
    bit [31:0] data;
  } T;
endclass
typedef Base::T alias_t;
module top;
  alias_t v;
endmodule
