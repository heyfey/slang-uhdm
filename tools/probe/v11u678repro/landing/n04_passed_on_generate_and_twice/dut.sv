interface T;
  logic a;
endinterface
interface I(T t);
  logic b;
endinterface
module gc(I k, output logic o);
  assign o = k.t.a;
endmodule
module ch(I i, output logic o);
  gc g(.k(i), .o(o));
endmodule
module mid(output logic [1:0] o);
  T t0();
  I i0(.t(t0));
  for (genvar n = 0; n < 2; n++) begin : gl
    ch c(.i(i0), .o(o[n]));
  end
endmodule
module top(output logic [1:0] o0, output logic [1:0] o1);
  mid m0(.o(o0));
  mid m1(.o(o1));
endmodule
