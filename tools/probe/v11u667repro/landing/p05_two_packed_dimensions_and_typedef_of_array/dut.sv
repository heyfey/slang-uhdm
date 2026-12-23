typedef struct packed { logic [1:0] a; logic b; } s_t;
typedef enum logic [1:0] {E0, E1, E2} e_t;
typedef s_t [1:0] sa_t;
interface ifp;
  s_t [1:0][2:0] vv;
  sa_t al;
  sa_t [1:0] al2;
endinterface
module ch(ifp i, output logic [2:0] y, output logic [2:0] z);
  assign y = i.vv[1][2];
  assign z = i.al[0] ^ i.al2[1][0];
endmodule
module top(output logic [2:0] y, output logic [2:0] z);
  ifp u ();
  ch c (.i(u), .y(y), .z(z));
endmodule
