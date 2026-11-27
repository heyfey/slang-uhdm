// § genIfacePortSelName551: control: the same writes at module level
interface ifc;
  logic [3:0] v;
  logic [3:0] r;
  modport m (output v, input r);
endinterface
module sub(ifc.m p, input logic [3:0] a, output logic [3:0] q);
  always_comb begin
    p.v[1] = a[0];
    p.v[0] = a[1];
    p.v[3:2] = a[3:2];
    q[0] = p.r[0];
  end
endmodule
module dut(input logic [3:0] a, output logic [3:0] o, output logic [3:0] q);
  ifc f();
  sub u(.p(f), .a(a), .q(q));
  assign f.r = a;
  assign o = f.v;
endmodule
