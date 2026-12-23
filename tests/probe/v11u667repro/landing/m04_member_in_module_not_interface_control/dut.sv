typedef enum logic [1:0] {R0, R1} r_t;
typedef struct packed { r_t [2:0] regTag; logic [3:0] d; } s_t;
typedef struct packed { int n; logic b; } t_t;
typedef union packed { logic [3:0] x; logic [3:0] y; } u_t;
typedef struct packed { u_t un; logic c; } w_t;
module top(input logic s, output logic [3:0] y);
  s_t ma [2];
  s_t ms;
  assign y = ma[s].d ^ ms.d;
endmodule
