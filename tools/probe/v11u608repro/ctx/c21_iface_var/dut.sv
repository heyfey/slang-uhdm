package p;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  typedef s_t a_t;
endpackage
interface ifc;
  p::a_t [1:0] d;
  modport m (input d);
endinterface
module c(ifc.m i, output logic [15:0] o); assign o = i.d; endmodule
module top(output logic [15:0] o);
  ifc i();
  c u(.i(i), .o(o));
  assign i.d = 16'h1234;
endmodule
