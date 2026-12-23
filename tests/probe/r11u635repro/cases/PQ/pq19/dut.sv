package ep;
  typedef logic [1:0] l_t;
  typedef bit [3:0] b_t;
  typedef struct packed { logic a; logic b; } s_t;
  typedef enum logic [1:0] {A, B} e_t;
endpackage
package sp;
  typedef struct packed { ep::l_t [1:0] m; logic z; } st_t;
endpackage
module top(output logic [4:0] o); endmodule
