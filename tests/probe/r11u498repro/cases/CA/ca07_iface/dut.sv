package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
endpackage
interface ifc #(parameter p::s_t C = '{a: 8'd6, b: 8'd9}) ();
  logic [7:0] d;
  assign d = C.b;
endinterface
module top(output logic [7:0] o);
  ifc u();
  assign o = u.d;
endmodule
