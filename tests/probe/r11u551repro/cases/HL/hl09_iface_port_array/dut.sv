// § lhsIfaceElemHpSpan551: an element of an interface-array PORT
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
  modport m (output v, w);
endinterface
module sub(ifc.m p [2], input logic [3:0] a);
  always_comb begin
    p[0].v = a;
    p[1].w[1] = a;
  end
endmodule
module dut(input logic [3:0] a, output logic [3:0] o);
  ifc f[2]();
  sub u(.p(f), .a(a));
  assign o = f[0].v;
endmodule
