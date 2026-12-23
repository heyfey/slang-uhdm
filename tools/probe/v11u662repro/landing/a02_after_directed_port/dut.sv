typedef logic [3:0] t_t;
typedef struct packed { logic [1:0] a; logic b; } s_t;
typedef enum logic [1:0] {E0, E1} e_t;
module top(input logic c, t_t a, t_t [1:0] b, output logic o);
  assign o = c ^ a[0] ^ b[1][0];
endmodule
