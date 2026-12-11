typedef logic [3:0] t_t;
typedef struct packed { logic [1:0] a; logic b; } s_t;
typedef enum logic [1:0] {E0, E1} e_t;
module top(input var t_t a, t_t b, t_t [1:0] d, output t_t y);
  assign y = a ^ b ^ d[0];
endmodule
