package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module top(input logic [$bits(pk::alias_t)-1:0] d, output logic o);
  wire [$bits(pk::alias_t)-1:0] m = ~d;
  assign o = m[3];
endmodule
