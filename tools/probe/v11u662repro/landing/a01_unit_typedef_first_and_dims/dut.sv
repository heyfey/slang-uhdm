typedef logic [3:0] t_t;
typedef struct packed { logic [1:0] a; logic b; } s_t;
typedef enum logic [1:0] {E0, E1} e_t;
module top(t_t a, t_t [1:0] b, input logic c);
endmodule
