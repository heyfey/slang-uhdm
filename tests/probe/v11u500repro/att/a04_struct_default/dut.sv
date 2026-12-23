// v11u500 attack: default is a packed struct, override by another struct.
package ps;
  typedef struct packed { logic [3:0] a; logic [1:0] b; } s6_t;
  typedef struct packed { logic [7:0] a; logic b; } s9_t;
endpackage
module leaf #(parameter type pay_t = ps::s6_t) (output logic o);
  localparam int PW = $bits(pay_t);
  localparam int PW2 = $bits(pay_t) * $bits(pay_t);
  assign o = '0;
endmodule
module dut(output logic o1, o2);
  leaf u1 (.o(o1));
  leaf #(.pay_t(ps::s9_t)) u2 (.o(o2));
endmodule
