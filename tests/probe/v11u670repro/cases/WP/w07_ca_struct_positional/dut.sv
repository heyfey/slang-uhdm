module top(output logic [79:0] a);
  typedef struct packed { logic [39:0] hi; logic [39:0] lo; } s_t;
  assign a = s_t'{40'h1, 40'h2};
endmodule
