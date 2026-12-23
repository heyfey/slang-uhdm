package pk;
  parameter int N = 4;
  typedef enum logic [1:0] { A0, A1, A2 } e_t;
  typedef struct packed { logic [1:0] x; logic y; } s_t;
  typedef e_t [N-1:0] ea_t;
endpackage
module top(output logic o);
  import pk::*;
  ea_t a;
  pk::ea_t b;
  assign o = a[0][0] ^ b[1][1];
endmodule
