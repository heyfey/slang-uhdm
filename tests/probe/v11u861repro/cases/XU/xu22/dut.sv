module top;
  typedef enum {R, G} col_t;
  typedef struct packed { logic [3:0] f; } s_t;
  parameter int P = 3;
  s_t s;
  initial $my_t(P, R, s.f);
endmodule
