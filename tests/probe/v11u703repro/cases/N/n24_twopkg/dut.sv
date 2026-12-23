package pk;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
package q;
  typedef struct packed { logic a; logic b; } s_t;
endpackage
module lf #(parameter type T = logic) (input logic i, output logic o);
  T v;
  assign v.a = i;
  assign o = v.a;
endmodule
module dut (input logic i, output logic o, output logic o2);
  lf #(.T(pk::s_t)) u (.i, .o);
  lf #(.T(q::s_t)) u2 (.i, .o(o2));
endmodule
