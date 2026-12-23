package pk;
  parameter int W = 6;
  typedef struct packed {
    logic [W-1:0] r;
    logic [3:0] data;
  } T;
endpackage
typedef pk::T alias_t;
module top;
  alias_t v;
endmodule
