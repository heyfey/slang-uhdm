package p;
  typedef struct packed { int w; int d; } s_t;
  localparam s_t S = '{w: 8, default: 3};
  typedef enum logic [S.d+S.w:0] { e0, e1 } e_t;
endpackage
module top; endmodule
