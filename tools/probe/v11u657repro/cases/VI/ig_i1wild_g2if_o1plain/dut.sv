package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
  typedef logic [4:0] vec_t;
  parameter int P = 3;
endpackage
module top(output logic o);
  import pk::*;
  if (1) begin : gi
    logic [$bits(pk::alias_t)-1:0] y;
    assign y = '0;
  end
  assign o = gi.y[1];
endmodule
