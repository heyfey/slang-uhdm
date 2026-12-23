// § lhsIfaceElemHpSpan551: an array port element written in two instances
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
  modport m (output v, w);
endinterface
module sub(ifc.m p [2], input logic [3:0] a);
  always_comb p[1].v = a;
  always_comb p[0].w[1] = a;
endmodule
module dut(input logic [3:0] a, output logic [3:0] o);
  ifc f[2]();
  ifc h[2]();
  sub u1(.p(f), .a(a));
  sub u2(.p(h), .a(~a));
  assign o = f[1].v ^ h[1].v;
endmodule
