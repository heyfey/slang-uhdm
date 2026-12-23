typedef struct packed {
  logic [3:0] r;
  logic [3:0] data;
} T;
typedef T alias_t;
module top;
  for (genvar i = 0; i < 3; i++) begin : g
    alias_t v;
  end
endmodule
