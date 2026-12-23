package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module top(input logic [6:0] d, output logic o);
  localparam logic [$bits(pk::alias_t)-1:0] LP = '1;
  logic [$bits(pk::alias_t)-1:0] v;
  assign v = d & LP;
  assign o = v[0];
endmodule
