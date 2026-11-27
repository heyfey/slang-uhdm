// § lhsIfaceElemHpSpan551: a nonblocking write in always_ff
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
endinterface
module dut(input logic clk, input logic [3:0] a, output logic [3:0] o);
  ifc f[2]();
  always_ff @(posedge clk) f[1].v <= a;
  assign o = f[1].v;
endmodule
