package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module top(input logic [6:0] d, output logic o);
  logic q;
  always_comb begin : blk
    automatic logic [$bits(pk::alias_t)-1:0] t = ~d;
    q = t[1];
  end
  assign o = q;
endmodule
