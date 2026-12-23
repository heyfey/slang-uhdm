typedef struct packed {
  logic [3:0] r;
  logic [3:0] data;
} T;
typedef T a_t;
typedef a_t b_t;
module top;
  b_t v;
endmodule
