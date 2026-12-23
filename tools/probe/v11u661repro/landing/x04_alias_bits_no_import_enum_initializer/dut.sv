package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module top(input logic [6:0] d, output logic o);
  logic [$bits(pk::alias_t)-1:0] v;
  wire [$bits(pk::alias_t)-1:0] n = ~d;
  assign v = n;
  if (1) begin : g
    enum logic [1:0] {A, B} st = B;
    logic q;
    always_comb q = (st == B) & v[0];
  end
  assign o = g.q;
endmodule
