interface T #(parameter W = 2);
  logic [W-1:0] d;
endinterface
interface U;
  logic e;
endinterface
interface I #(parameter N = 1)(T t, U u);
  logic [N-1:0] b;
endinterface
module ch(I i, output logic [3:0] o);
  assign o = {i.u.e, i.b[0], i.t.d[1:0]};
endmodule
module top(output logic [3:0] o0, output logic [3:0] o1);
  T #(.W(4)) t0();
  T t1();
  U u0();
  I #(.N(3)) i0(.t(t0), .u(u0));
  I i1(.u(u0), .t(t1));
  ch c0(.i(i0), .o(o0));
  ch c1(.i(i1), .o(o1));
endmodule
