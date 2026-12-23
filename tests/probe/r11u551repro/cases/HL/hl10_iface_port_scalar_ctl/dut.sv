// § lhsIfaceElemHpSpan551: control: a scalar interface port's member
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
  modport m (output v, w);
endinterface
module sub(ifc.m p, input logic [3:0] a);
  always_comb p.v = a;
endmodule
module dut(input logic [3:0] a, output logic [3:0] o);
  ifc f();
  sub u(.p(f), .a(a));
  assign o = f.v;
endmodule
