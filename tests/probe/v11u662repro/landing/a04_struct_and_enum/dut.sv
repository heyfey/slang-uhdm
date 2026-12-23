typedef logic [3:0] t_t;
typedef struct packed { logic [1:0] a; logic b; } s_t;
typedef enum logic [1:0] {E0, E1} e_t;
module top(s_t s, e_t e, s_t [1:0] sa, output logic o);
endmodule
