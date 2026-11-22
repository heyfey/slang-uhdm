package p;
  typedef struct packed { int w; int d; } s_t;
  localparam s_t S = '{w: 8, d: 2};
  typedef enum logic [S.w-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
