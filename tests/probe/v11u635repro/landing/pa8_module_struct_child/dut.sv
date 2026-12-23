package ep;
  typedef logic [1:0] l_t;
  typedef struct packed { logic a; logic b; } s_t;
  typedef enum logic [1:0] {A, B} e_t;
endpackage
module c(input logic [4:0] i, output logic [4:0] o);
  typedef struct packed { ep::l_t [1:0] m; logic z; } st_t;
  st_t v;
  assign v = i;
  assign o = v;
endmodule
module top(input logic [4:0] i, output logic [4:0] o, p);
  c u0(i, o);
  c u1(i, p);
endmodule
