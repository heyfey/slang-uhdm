typedef struct packed {
  logic [3:0] r;
  logic [3:0] data;
} T;
typedef T alias_t;
module child;
  alias_t v;
endmodule
module top;
  child u1();
  child u2();
  child u3();
endmodule
