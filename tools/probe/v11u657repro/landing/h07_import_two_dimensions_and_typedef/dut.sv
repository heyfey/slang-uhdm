package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  typedef vec_t valias_t;
endpackage
module top(output logic o);
  import pk::*;
  typedef logic [$bits(pk::alias_t)-1:0] w_t;
  w_t x;
  logic [$bits(pk::valias_t)-1:0][$bits(pk::alias_t)-1:0] y;
  assign o = x[0] ^ y[1][2];
endmodule
