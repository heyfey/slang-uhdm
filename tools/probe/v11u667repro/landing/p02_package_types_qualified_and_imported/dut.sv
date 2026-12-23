package pk;
  typedef struct packed { logic [1:0] a; logic b; } s_t;
  typedef enum logic [1:0] {E0, E1, E2} e_t;
endpackage
interface ifq;
  pk::s_t [1:0] v;
  pk::e_t [2:0] ev;
endinterface
interface ifb;
  import pk::*;
  s_t [1:0] v;
  e_t [2:0] ev;
endinterface
module cq(ifq i, output logic [2:0] y);
  assign y = i.v[0];
endmodule
module cb(ifb i, output logic [2:0] y);
  assign y = i.v[1];
endmodule
module top(output logic [2:0] y, output logic [2:0] z);
  ifq u ();
  ifb w ();
  cq c0 (.i(u), .y(y));
  cb c1 (.i(w), .y(z));
endmodule
