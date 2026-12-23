package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module top(input logic [6:0] d, output logic o);
  wire [$bits(pk::alias_t)-1:0] arr [2];
  wire [$bits(pk::alias_t)-1:0] m = d ^ 7'h3;
  assign arr[0] = d;
  assign arr[1] = m;
  assign o = arr[1][0];
endmodule
