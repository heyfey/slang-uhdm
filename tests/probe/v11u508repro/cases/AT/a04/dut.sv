package p;
  typedef struct packed { int w; int d; } s_t;
  localparam s_t S = '{default: 4};
  typedef enum logic [S.d-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
