package ep;
  typedef logic [1:0] l_t;
  typedef bit [3:0] b_t;
  typedef struct packed { logic a; logic b; } s_t;
  typedef enum logic [1:0] {A, B} e_t;
endpackage
package sp;
  typedef ep::l_t [1:0] arr_t;
endpackage
module top(input sp::arr_t i, output logic [3:0] o); assign o = i; endmodule
