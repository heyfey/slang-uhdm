package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module top(input logic [6:0] d, output logic o);
  import pk::*;
  if (1) begin : g
    wire [$bits(pk::alias_t)-1:0] n = d;
  end
  wire [$bits(pk::alias_t)-1:0] m = ~d;
  assign o = g.n[0] ^ m[1];
endmodule
