package pk;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  typedef enum logic [1:0] {E0, E1} e_t;
endpackage
module top import pk::*; (s_t s, s_t [1:0] sa, e_t e, input logic c);
endmodule
