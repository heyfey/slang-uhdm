package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  parameter int P = 3;
endpackage
module top(input logic [48:0] d, output logic o);
  import pk::*;
  logic [$bits(pk::alias_t)-1:0][$bits(pk::alias_t)-1:0] y;
  assign y = d;
  assign o = y[1][1];
endmodule
