typedef struct packed {
  logic [3:0] r;
  logic [3:0] data;
} T;
typedef T [1:0] alias_t;
module top;
  alias_t v;
endmodule
