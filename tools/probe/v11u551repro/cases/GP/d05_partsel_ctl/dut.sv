// § genProcTrailSelName551: control: an indexed part select and a two-level select
interface ifc;
  logic [3:0] v;
  logic [3:0] r;
  logic [1:0][3:0] w;
  modport m (output v, w, input r);
endinterface
module sub(ifc.m p, input logic [3:0] a, output logic [3:0] q);
  for (genvar i = 0; i < 2; i++) begin : g
    always_comb begin
      p.v[i*2+:2] = a[i*2+:2];
      p.w[i][1] = a[i];
      q[i] = p.r[i];
    end
  end
endmodule
module dut(input logic [3:0] a, output logic [3:0] o, output logic [3:0] q);
  ifc f();
  sub u(.p(f), .a(a), .q(q));
  assign f.r = a;
  assign o = f.v;
endmodule
