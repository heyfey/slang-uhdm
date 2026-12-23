// § genProcTrailSelName551: an interface instance local to a generate block
interface ifc;
  logic [3:0] v;
  logic [3:0] r;
  logic [1:0][3:0] w;
  modport m (output v, w, input r);
endinterface
module dut(input logic [3:0] a, output logic [3:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    ifc l();
    always_comb begin
      l.v[i] = a[i];
      l.v[1-i] = 1'b0;
    end
    assign l.r = a;
  end
  assign o = g[0].l.v;
endmodule
