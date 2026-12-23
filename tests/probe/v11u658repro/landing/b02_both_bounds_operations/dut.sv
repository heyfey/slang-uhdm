package pk;
  parameter int N = 4;
  typedef enum logic [1:0] { A0, A1, A2 } e_t;
  typedef struct packed { logic [1:0] x; logic y; } s_t;
  typedef e_t [N-1:N-3] ea_t;
endpackage
module top(input pk::ea_t a, output logic o);
  import pk::*;
  assign o = a[N-1][0];
endmodule
