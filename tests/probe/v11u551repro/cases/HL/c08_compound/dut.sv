// § lhsIfaceElemHpSpan551: compound and increment assignments
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
  modport m (output v, w);
endinterface
module dut(input logic clk, input logic [3:0] a, output logic [3:0] o);
  ifc f[2]();
  always_ff @(posedge clk) begin
    f[0].v += a;
    f[1].w[0] |= a;
  end
  assign o = f[0].v;
endmodule
