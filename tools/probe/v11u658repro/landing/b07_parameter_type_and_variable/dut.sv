package pk;
  parameter int N = 4;
  typedef enum logic [1:0] { A0, A1, A2 } e_t;
  typedef struct packed { logic [1:0] x; logic y; } s_t;
  typedef e_t [N-1:0] ea_t;
  parameter ea_t K = '{A2, A1, A0, A1};
endpackage
module top(output logic [1:0] o);
  pk::ea_t v;
  assign v = pk::K;
  assign o = v[2];
endmodule
