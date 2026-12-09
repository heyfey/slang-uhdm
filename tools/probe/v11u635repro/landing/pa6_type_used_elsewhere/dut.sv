package ep;
  typedef logic [1:0] l_t;
  typedef struct packed { logic a; logic b; } s_t;
  typedef enum logic [1:0] {A, B} e_t;
endpackage
package sp;
  typedef struct packed { ep::l_t [1:0] m; logic z; } st_t;
endpackage
module top(input sp::st_t i, input ep::l_t k, output logic [4:0] o, output ep::l_t q);
  assign o = i;
  assign q = k;
endmodule
