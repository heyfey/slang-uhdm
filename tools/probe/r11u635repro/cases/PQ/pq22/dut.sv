package ep;
  parameter int unsigned N = 1;
  typedef logic [N-1:0] r_t;
endpackage
package sp;
  import ep::*;
  typedef struct packed { r_t [1:0] m; logic z; } st_t;
endpackage
module top(input sp::st_t i, output logic [2:0] o); assign o = i; endmodule
