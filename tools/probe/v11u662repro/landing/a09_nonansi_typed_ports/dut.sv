typedef logic [3:0] t_t;
typedef struct packed { logic [1:0] a; logic b; } s_t;
typedef enum logic [1:0] {E0, E1} e_t;
module top(a, b, o);
  input t_t a;
  input t_t [1:0] b;
  output logic o;
  assign o = a[0] ^ b[0][0];
endmodule
