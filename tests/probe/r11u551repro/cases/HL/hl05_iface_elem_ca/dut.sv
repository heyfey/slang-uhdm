// § lhsIfaceElemHpSpan551: the interface-array element's member as a continuous-assignment Lhs
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
endinterface
module dut(input logic [3:0] a, output logic [3:0] o);
  ifc f[2]();
  assign f[1].v = a;
  assign o = f[1].v;
endmodule
