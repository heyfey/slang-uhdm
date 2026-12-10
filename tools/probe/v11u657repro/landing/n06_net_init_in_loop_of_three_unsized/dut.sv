package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module top(input logic [6:0] d, output logic [2:0] o);
  import pk::*;
  for (genvar i = 0; i < 3; i++) begin : g
    wire [$bits(pk::alias_t)-'d1:0] m = d + i;
    assign o[i] = m[i];
  end
endmodule
