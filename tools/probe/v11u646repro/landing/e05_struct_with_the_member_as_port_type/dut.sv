package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
  typedef struct packed { arr_t m; } s_t;
endpackage
module dut import p::*; (input s_t x, output s_t y);
  assign y = x;
endmodule
