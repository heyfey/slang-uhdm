package p;
  typedef struct packed { int w; int d; } s_t;
  localparam s_t S = '{6, 3};
  typedef enum logic [$bits(S)-60:0] { e0, e1 } e_t;
endpackage
module top; endmodule
