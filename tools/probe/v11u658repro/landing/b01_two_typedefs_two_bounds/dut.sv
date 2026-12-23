package pk;
  parameter int N = 4;
  typedef enum logic [1:0] { A0, A1, A2 } e_t;
  typedef struct packed { logic [1:0] x; logic y; } s_t;
  typedef e_t [N-1:0] ea_t;
  typedef s_t [N-1:0] sa_t;
endpackage
module top(input pk::ea_t a, input pk::sa_t b, output logic o);
  assign o = a[0][0] ^ b[1].y;
endmodule
