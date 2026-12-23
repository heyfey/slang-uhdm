typedef struct packed { logic [1:0] a; logic b; } s_t;
typedef enum logic [1:0] {E0, E1, E2} e_t;
interface ifp;
  s_t [1:0] v;
  e_t [2:0] ev;
  s_t one;
endinterface
module ch(ifp i, output logic [2:0] y, output logic [1:0] z);
  assign y = i.v[0];
  assign z = i.ev[1];
endmodule
module top(output logic [2:0] y, output logic [1:0] z);
  ifp u ();
  ch c (.i(u), .y(y), .z(z));
endmodule
