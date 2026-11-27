// § genProcTrailSelName551: nonblocking writes in a generate-for always_ff
interface ifc;
  logic [3:0] v;
  logic [3:0] r;
  logic [1:0][3:0] w;
  modport m (output v, w, input r);
endinterface
module sub(ifc.m p, input logic clk, input logic [3:0] a, output logic [3:0] q);
  for (genvar i = 0; i < 4; i++) begin : g
    always_ff @(posedge clk) begin
      p.v[i] <= a[i];
      q[i] <= p.r[i];
    end
  end
endmodule
module dut(input logic clk, input logic [3:0] a, output logic [3:0] o, output logic [3:0] q);
  ifc f();
  sub u(.p(f), .clk, .a(a), .q(q));
  assign f.r = a;
  assign o = f.v;
endmodule
