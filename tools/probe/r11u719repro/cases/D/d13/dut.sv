package pk;
  typedef struct packed {
    logic [3:0] r;
    logic [3:0] data;
  } T;
endpackage
typedef pk::T alias_t;
module child (input alias_t i);
endmodule
module top (input alias_t a, input alias_t b);
  child u1 (.i(a));
  child u2 (.i(b));
endmodule
