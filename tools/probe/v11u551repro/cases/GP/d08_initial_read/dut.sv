// § genProcTrailSelName551: reads and writes in a generate-for initial block and a const index
interface ifc;
  logic [3:0] v;
  logic [3:0] r;
  logic [1:0][3:0] w;
  modport m (output v, w, input r);
endinterface
module sub(ifc.m p, input logic [3:0] a, output logic [3:0] q);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin
      p.v[i+2] = a[1];
      p.v[i] = p.r[3];
      q[i] = p.r[0];
      q[i+2] = 1'b0;
    end
  end
endmodule
module dut(input logic [3:0] a, output logic [3:0] o, output logic [3:0] q);
  ifc f();
  sub u(.p(f), .a(a), .q(q));
  assign f.r = a;
  assign o = f.v;
endmodule
