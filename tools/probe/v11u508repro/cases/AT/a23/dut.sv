module top;
  typedef struct packed { logic [3:0] w; logic [3:0] d; } s_t;
  localparam s_t S = '{w: 4'd8, d: 4'd2};
  typedef enum logic [S.w-1:0] { e0, e1 } e_t;
  e_t x;
endmodule
