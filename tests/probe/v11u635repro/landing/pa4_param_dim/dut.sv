package ep;
  typedef logic [1:0] l_t;
  typedef struct packed { logic a; logic b; } s_t;
  typedef enum logic [1:0] {A, B} e_t;
endpackage
package sp;
  parameter int N = 2;
  typedef struct packed { ep::l_t [N-1:0] m; logic z; } st_t;
endpackage
module top(input sp::st_t i, output logic [4:0] o); assign o = i; endmodule
