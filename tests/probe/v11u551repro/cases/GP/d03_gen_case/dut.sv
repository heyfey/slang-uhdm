// § genProcTrailSelName551: a generate-case block
interface ifc;
  logic [3:0] v;
  logic [3:0] r;
  logic [1:0][3:0] w;
  modport m (output v, w, input r);
endinterface
module sub #(parameter int M = 1) (ifc.m p, input logic [3:0] a, output logic [3:0] q);
  case (M)
    1: begin : gc
      always_comb begin
        p.v[2] = a[2];
        q[0] = p.r[3];
      end
    end
    default: begin : gd
      always_comb p.v[0] = a[0];
    end
  endcase
endmodule
module dut(input logic [3:0] a, output logic [3:0] o, output logic [3:0] q);
  ifc f();
  sub u(.p(f), .a(a), .q(q));
  assign f.r = a;
  assign o = f.v;
endmodule
