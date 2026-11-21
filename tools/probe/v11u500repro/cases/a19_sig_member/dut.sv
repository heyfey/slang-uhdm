// v11u500 attack: $bits of a member of a struct signal over a type parameter.
package pm;
  typedef struct packed { logic [3:0] a; logic [1:0] b; } s_t;
  typedef struct packed { logic [9:0] a; logic [5:0] b; } w_t;
endpackage
module leaf #(parameter type req_t = pm::s_t) (input req_t r, output logic o);
  localparam int A = $bits(r.a);
  localparam int B = $bits(r.b) + $bits(r);
  assign o = r.b[0];
endmodule
module dut(input pm::s_t i, input pm::w_t j, output logic o1, o2);
  leaf u1 (.r(i), .o(o1));
  leaf #(.req_t(pm::w_t)) u2 (.r(j), .o(o2));
endmodule
