// § lhsIfaceElemHpSpan551: the member's element written
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
endinterface
module dut(input logic [3:0] a, output logic [7:0] o);
  ifc f[2]();
  always_comb begin
    f[1].w[0] = a;
    f[1].w[1] = ~a;
  end
  assign o = f[1].w;
endmodule
