// § genProcTrailSelName551: an unnamed generate-if block
interface ifc;
  logic [3:0] v;
  logic [3:0] r;
  logic [1:0][3:0] w;
  modport m (output v, w, input r);
endinterface
module sub(ifc.m p, input logic [3:0] a, output logic [3:0] q);
  if (1) begin
    always_comb begin
      p.v[1] = a[1];
      q[2] = p.r[2];
    end
  end
  assign p.v[0] = 1'b0;
  assign p.v[3:2] = '0;
  assign q[1:0] = '0;
  assign q[3] = 1'b0;
endmodule
module dut(input logic [3:0] a, output logic [3:0] o, output logic [3:0] q);
  ifc f();
  sub u(.p(f), .a(a), .q(q));
  assign f.r = a;
  assign o = f.v;
endmodule
