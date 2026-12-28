package pk;
  typedef struct packed { logic a; logic b; } t_t;
endpackage

module top (input pk::t_t d, output pk::t_t q);
  assign q = d;
endmodule
