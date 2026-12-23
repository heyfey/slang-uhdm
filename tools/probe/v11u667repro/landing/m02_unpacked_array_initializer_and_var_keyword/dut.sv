typedef enum logic [1:0] {R0, R1} r_t;
typedef struct packed { r_t [2:0] regTag; logic [3:0] d; } s_t;
typedef struct packed { int n; logic b; } t_t;
typedef union packed { logic [3:0] x; logic [3:0] y; } u_t;
typedef struct packed { u_t un; logic c; } w_t;
interface ifm;
  s_t ma [2];
  var s_t mv;
  s_t mi = '0;
  s_t [1:0] mp;
endinterface
module ch(ifm i, input logic s, output logic [3:0] y);
  assign y = i.ma[s].d ^ i.mv.d ^ i.mi.d ^ i.mp[0].d;
endmodule
module top(input logic s, output logic [3:0] y);
  ifm u ();
  ch c (.i(u), .s(s), .y(y));
endmodule
