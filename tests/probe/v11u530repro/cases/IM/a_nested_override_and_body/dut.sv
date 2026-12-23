// v11u530 attack IM: a nested imported pattern parameter read as an override actual AND in the body
package pkg;
  typedef struct packed { logic [3:0] q; logic [1:0] r; } inner_t;
  typedef struct packed { inner_t n; logic [2:0] t; } outer_t;
  parameter outer_t NEST = '{n: '{q: 4'ha, r: 2'b01}, t: 3'b101};
endpackage
module sub #(parameter bit R = 0) (output logic o); assign o = R; endmodule
module top import pkg::*; (output logic o, output logic [2:0] p);
  sub #(.R(NEST)) u (.o(o));
  assign p = NEST.t;
endmodule
