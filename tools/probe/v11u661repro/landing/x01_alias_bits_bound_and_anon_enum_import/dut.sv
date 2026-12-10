package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module top(input logic [6:0] d, output logic o);
  import pk::*;
  logic [$bits(pk::alias_t)-1:0] v;
  assign v = d;
  if (1) begin : g
    enum logic [1:0] {A, B} st;
    assign st = v[0] ? B : A;
  end
  assign o = (g.st == g.B);
endmodule
