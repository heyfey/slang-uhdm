// § lhsIfaceElemHpSpan551: an array port element written in always_ff inside a generate loop
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
  modport m (output v, w);
endinterface
module sub(ifc.m p [2], input logic clk, input logic [3:0] a);
  for (genvar i = 0; i < 2; i++) begin : g
    always_ff @(posedge clk) begin
      p[i].v <= a;
      p[i].w[0] <= a;
    end
  end
endmodule
module dut(input logic clk, input logic [3:0] a, output logic [3:0] o);
  ifc f[2]();
  sub u(.p(f), .clk, .a);
  assign o = f[1].v;
endmodule
