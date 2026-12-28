package pk;
  typedef struct packed { logic a; logic b; } t_t;
endpackage
module top;
  wire pk::t_t dv = 2'b01;
endmodule
