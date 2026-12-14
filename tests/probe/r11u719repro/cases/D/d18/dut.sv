typedef struct packed {
  logic [3:0] r;
  logic [3:0] data;
} T;
typedef struct packed {
  logic [3:0] r;
  logic [3:0] data;
} alias_t;
module top;
  alias_t v;
endmodule
