// v11u530 attack IM: a nested imported pattern parameter read in an always_comb
package pkg;
  typedef struct packed { logic [3:0] q; logic [1:0] r; } inner_t;
  typedef struct packed { inner_t n; logic [2:0] t; } outer_t;
  parameter outer_t NEST = '{n: '{q: 4'ha, r: 2'b01}, t: 3'b101};
endpackage
module top(output logic [2:0] o);
  import pkg::*;
  always_comb o = NEST.t;
endmodule
