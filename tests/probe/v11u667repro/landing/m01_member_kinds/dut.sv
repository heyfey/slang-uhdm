typedef enum logic [1:0] {R0, R1} r_t;
typedef struct packed { r_t [2:0] regTag; logic [3:0] d; } s_t;
typedef struct packed { int n; logic b; } t_t;
typedef union packed { logic [3:0] x; logic [3:0] y; } u_t;
typedef struct packed { u_t un; logic c; } w_t;
interface ifm;
  s_t ms;
  t_t mt;
  w_t mw;
endinterface
module ch(ifm i, output logic [3:0] y);
  assign y = i.ms.d ^ i.mw.un.x;
endmodule
module top(output logic [3:0] y);
  ifm u ();
  ch c (.i(u), .y(y));
endmodule
