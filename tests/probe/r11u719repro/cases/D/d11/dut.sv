typedef union packed {
  logic [7:0] r;
  logic [7:0] data;
} T;
typedef T alias_t;
module top;
  alias_t v;
endmodule
