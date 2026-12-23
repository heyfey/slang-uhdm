package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module top(input logic [6:0] d, output logic o);
  import pk::*;
  wire [$bits(pk::alias_t)-1:0] m;
  assign m = ~d;
  assign o = m[1];
endmodule
