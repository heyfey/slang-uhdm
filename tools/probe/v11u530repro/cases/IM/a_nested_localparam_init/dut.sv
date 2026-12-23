// v11u530 attack IM: a nested imported pattern parameter as a module localparam initializer, then read
package pkg;
  typedef struct packed { logic [3:0] q; logic [1:0] r; } inner_t;
  typedef struct packed { inner_t n; logic [2:0] t; } outer_t;
  parameter outer_t NEST = '{n: '{q: 4'ha, r: 2'b01}, t: 3'b101};
endpackage
module top import pkg::*; (output logic [2:0] o);
  localparam outer_t L = NEST;
  assign o = L.t;
endmodule
