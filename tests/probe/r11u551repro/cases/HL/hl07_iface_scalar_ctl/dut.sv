// § lhsIfaceElemHpSpan551: control: a scalar interface instance's member
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
endinterface
module dut(input logic [3:0] a, output logic [3:0] o);
  ifc f();
  always_comb f.v = a;
  assign o = f.v;
endmodule
