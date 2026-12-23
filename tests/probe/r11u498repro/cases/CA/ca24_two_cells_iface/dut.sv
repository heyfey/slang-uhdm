package p;
  typedef struct packed { logic [7:0] n; logic [7:0] m; } s_t;
endpackage
interface ifc #(parameter p::s_t C = '{n: 8'd6, m: 8'd9}) ();
  logic [31:0] d;
  logic [3:0] e;
  assign d = C.n;
  assign e = C.n;
endinterface
module top(output logic [31:0] o, output logic [3:0] q);
  ifc u();
  assign o = u.d;
  assign q = u.e;
endmodule
