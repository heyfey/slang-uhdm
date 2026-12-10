package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  typedef vec_t valias_t;
endpackage
module top(input logic [$bits(pk::alias_t)-1:0] d, output logic [7:0] n, output logic o);
  import pk::*;
  alias_t s;
  assign s = d;
  assign n = $bits(pk::valias_t);
  assign o = s.b[0];
endmodule
