// § genProcTrailSelName551: two instances of the generating module
interface ifc;
  logic [3:0] v;
  logic [3:0] r;
  logic [1:0][3:0] w;
  modport m (output v, w, input r);
endinterface
module sub(ifc.m p, input logic [3:0] a, output logic [3:0] q);
  for (genvar i = 0; i < 4; i++) begin : g
    always_comb begin
      p.v[i] = a[i];
      q[i] = p.r[i];
    end
  end
endmodule
module dut(input logic [3:0] a, output logic [3:0] o, output logic [3:0] q1, output logic [3:0] q2);
  ifc f();
  ifc h();
  sub u1(.p(f), .a(a), .q(q1));
  sub u2(.p(h), .a(~a), .q(q2));
  assign f.r = a;
  assign h.r = ~a;
  assign o = f.v ^ h.v;
endmodule
