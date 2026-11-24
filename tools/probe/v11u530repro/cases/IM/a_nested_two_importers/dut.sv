// v11u530 attack IM: a nested pattern parameter imported by three modules, read in two
package pkg;
  typedef struct packed { logic [3:0] q; logic [1:0] r; } inner_t;
  typedef struct packed { inner_t n; logic [2:0] t; } outer_t;
  parameter outer_t NEST = '{n: '{q: 4'ha, r: 2'b01}, t: 3'b101};
endpackage
module c1 import pkg::*; (output logic [2:0] o); assign o = NEST.t; endmodule
module c2 import pkg::*; (output logic [3:0] o); assign o = NEST.n.q; endmodule
module c3 import pkg::*; (output logic o); assign o = 1'b0; endmodule
module top(output logic [2:0] a, output logic [3:0] b, output logic c);
  c1 u1(.o(a)); c2 u2(.o(b)); c3 u3(.o(c));
endmodule
