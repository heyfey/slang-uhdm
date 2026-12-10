package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  parameter int P = 3;
endpackage
module top(input logic [6:0] d, output logic o);
  if (1) begin : g
    import pk::*;
    wire [$bits(pk::alias_t)-1:0] y = d;
    assign o = y[1];
  end
endmodule
