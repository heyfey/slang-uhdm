package pk;
  typedef struct packed { logic [3:0] a; logic b; } base_t;
  typedef base_t alias_t;
endpackage
module top(output logic [$bits(pk::alias_t)-1:0] o);
  assign o = '0;
endmodule
