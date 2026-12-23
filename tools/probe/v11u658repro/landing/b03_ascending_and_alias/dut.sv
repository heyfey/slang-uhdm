package pk;
  parameter int N = 4;
  typedef enum logic [1:0] { A0, A1, A2 } e_t;
  typedef struct packed { logic [1:0] x; logic y; } s_t;
  typedef e_t [0:N-1] ea_t;
  typedef ea_t eb_t;
  typedef eb_t ec_t;
endpackage
module top(input pk::ec_t a, output logic o);
  assign o = a[1][0];
endmodule
