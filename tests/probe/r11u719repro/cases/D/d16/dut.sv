typedef enum logic [1:0] {A, B, C} e_t;
typedef struct packed {
  e_t k;
  logic [3:0] data;
} T;
typedef T alias_t;
module top;
  alias_t v;
endmodule
