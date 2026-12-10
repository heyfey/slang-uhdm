package pk;
  typedef struct packed { logic [3:0] a; logic [2:0] b; } base_t;
  typedef base_t alias_t;
endpackage
module top(input logic [6:0] d, output logic o);
  tri [$bits(pk::alias_t)-1:0] t = ~d;
  wand [$bits(pk::alias_t)-1:0] w = d & 7'h55;
  assign o = t[0] ^ w[1];
endmodule
