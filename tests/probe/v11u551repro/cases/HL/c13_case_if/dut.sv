// § lhsIfaceElemHpSpan551: element member writes under if and case
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
  modport m (output v, w);
endinterface
module dut(input logic [1:0] s, input logic [3:0] a, output logic [3:0] o);
  ifc f[2]();
  always_comb begin
    f[0].v = '0;
    if (s[0]) f[0].v = a;
    case (s)
      2'd1: f[1].v = a;
      default: f[1].v = '0;
    endcase
  end
  assign o = f[0].v | f[1].v;
endmodule
