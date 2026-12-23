typedef struct {
  real r;
  bit [31:0] data;
} T;
typedef T alias_t;
module top;
  alias_t v [2];
  T w;
endmodule
