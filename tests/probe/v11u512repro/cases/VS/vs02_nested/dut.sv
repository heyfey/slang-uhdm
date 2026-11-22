module top();
  typedef struct packed signed { logic [1:0] x; } in_t;
  typedef struct packed { in_t i; logic [1:0] y; } out_t;
  out_t v;
endmodule
