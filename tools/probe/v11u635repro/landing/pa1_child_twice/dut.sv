package ep;
  typedef logic [1:0] l_t;
  typedef struct packed { logic a; logic b; } s_t;
  typedef enum logic [1:0] {A, B} e_t;
endpackage
package sp;
  typedef struct packed { ep::l_t [1:0] m; logic z; } st_t;
endpackage
module c(input sp::st_t i, output logic [4:0] o); assign o = i; endmodule
module top(input sp::st_t i, j, output logic [4:0] o, p);
  c u0(i, o);
  c u1(j, p);
endmodule
