// § genIfacePortSelName551: an interface port member's element in a generate-for always_comb
interface ifc;
  logic [3:0] v;
  logic [3:0] r;
  modport m (output v, input r);
endinterface
module sub(ifc.m p, input logic [3:0] a, output logic [3:0] q);
  for (genvar i = 0; i < 4; i++) begin : g
    always_comb begin
      p.v[i] = a[i];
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
