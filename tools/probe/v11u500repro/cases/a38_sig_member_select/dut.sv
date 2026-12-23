// v11u500 attack: $bits of a select of a struct member, and of a member missing from the default.
package pm2;
  typedef struct packed { logic [3:0] a; logic [1:0] b; } s_t;
  typedef struct packed { logic [3:0] a; logic [1:0] b; logic [2:0] c; } x_t;
endpackage
module leaf #(parameter type req_t = pm2::s_t) (input req_t r, output logic o);
  localparam int A = $bits(r.a[1:0]);
  localparam int B = $bits(r.a[0]);
  assign o = r.b[0];
endmodule
module leaf2 #(parameter type req_t = pm2::s_t) (input req_t r, output logic o);
  localparam int C = $bits(r.c);
  assign o = r.b[0];
endmodule
module dut(input pm2::s_t i, input pm2::x_t j, output logic o1, o2);
  leaf u1 (.r(i), .o(o1));
  leaf2 #(.req_t(pm2::x_t)) u2 (.r(j), .o(o2));
endmodule
