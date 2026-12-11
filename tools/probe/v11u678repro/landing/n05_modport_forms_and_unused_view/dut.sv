interface T;
  logic a;
  modport m(input a);
endinterface
interface I(T t);
  logic b;
  modport mp(input b);
endinterface
interface J(T.m t);
  logic b;
endinterface
module ch(I.mp i, output logic o);
  assign o = i.b;
endmodule
module ch2(J j, output logic o);
  assign o = j.t.a;
endmodule
module ch3(I i, output logic o);
  assign o = 1'b0;
endmodule
module top(output logic o, output logic o2, output logic o3);
  T t0();
  I i0(.t(t0));
  J j0(.t(t0));
  ch c0(.i(i0), .o(o));
  ch2 c1(.j(j0), .o(o2));
  ch3 c2(.i(i0), .o(o3));
endmodule
