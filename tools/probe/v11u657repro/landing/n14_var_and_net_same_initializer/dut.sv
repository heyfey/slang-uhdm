package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module top(input logic [6:0] d, output logic o);
  import pk::*;
  wire [$bits(pk::alias_t)-1:0] m = ~d;
  logic [$bits(pk::alias_t)-1:0] v = '1;
  var logic [$bits(pk::alias_t)-1:0] w = 7'd5;
  assign o = m[0] ^ v[1] ^ w[2];
endmodule
