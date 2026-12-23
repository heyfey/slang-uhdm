interface T;
  logic a;
  logic [3:0] d;
endinterface
interface I(T t);
  logic b;
endinterface
module ch(I i, output logic o);
  assign o = i.t.a & i.b;
endmodule
module ch2(I j, output logic [3:0] q);
  assign q = j.t.d;
endmodule
module top(output logic o, output logic [3:0] q, output logic o2);
  T t0();
  T t1();
  I i0(.t(t0));
  I i1(t1);
  ch c0(.i(i0), .o(o));
  ch2 c1(.j(i0), .q(q));
  ch c2(i1, o2);
endmodule
