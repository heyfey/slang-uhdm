// v11u530 attack IM: a wide imported pattern parameter passed as an override actual into a struct formal, and read
package kp;
  typedef struct packed { logic [95:0] P; logic [7:0] q; } app_t;
  parameter app_t A = '{P: 96'(96'h4c52_5443), q: 8'h7};
endpackage
module sub import kp::*; #(parameter app_t C = '0) (output logic [7:0] o); assign o = C.q; endmodule
module top import kp::*; (output logic [7:0] o, output logic [7:0] p);
  sub #(.C(A)) u (.o(o));
  assign p = A.q;
endmodule
