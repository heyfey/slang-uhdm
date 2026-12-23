// r11u530 grid IM: a nested pattern parameter imported and read only as an override actual (struct formal)
package pkg;
  typedef struct packed { logic [3:0] q; logic [1:0] r; } inner_t;
  typedef struct packed { inner_t n; logic [2:0] t; } outer_t;
  parameter outer_t NEST = '{n: '{q: 4'ha, r: 2'b01}, t: 3'b101};
endpackage
module sub import pkg::*; #(parameter outer_t R = '0) (output logic o); assign o = R.t[0]; endmodule
module top import pkg::*; (output logic o);
  sub #(.R(NEST)) u (.o(o));
endmodule
