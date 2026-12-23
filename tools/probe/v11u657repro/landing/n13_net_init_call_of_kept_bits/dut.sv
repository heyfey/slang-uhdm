package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module top(input logic [6:0] d, output logic o);
  wire [$bits(pk::alias_t)-1:0] m = $bits(pk::alias_t);
  wire [7:0] k = $bits(pk::alias_t) + 1;
  assign o = m[0] ^ k[1] ^ d[0];
endmodule
