package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module top(input logic [6:0] d, output logic [2:0] o);
  import pk::*;
  for (genvar i = 0; i < 3; i++) begin : g
    enum logic [1:0] {A, B} st;
    logic [$bits(pk::alias_t)-1:0] v;
    assign v = d >> i;
    assign st = v[0] ? B : A;
    assign o[i] = (st == B);
  end
endmodule
