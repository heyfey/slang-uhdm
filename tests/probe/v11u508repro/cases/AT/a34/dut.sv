package p;
  typedef struct packed { int w; int d; } s_t;
  localparam s_t S [2] = '{'{w: 8, d: 2}, '{w: 4, d: 1}};
  typedef enum logic [S[1].w-1:0] { e0, e1 } e_t;
endpackage
module top; endmodule
