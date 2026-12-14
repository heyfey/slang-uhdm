class Base;
  typedef struct packed {
    logic [3:0] r;
    logic [3:0] data;
  } T;
endclass
typedef Base::T alias_t;
module top;
  alias_t v;
endmodule
