// § genIfacePortSelName551: an interface INSTANCE's member element in a generate-for always_comb
interface ifc;
  logic [3:0] v;
  logic [3:0] r;
  modport m (output v, input r);
endinterface
module dut(input logic [3:0] a, output logic [3:0] o);
  ifc f();
  for (genvar i = 0; i < 4; i++) begin : g
    always_comb f.v[i] = a[i];
  end
  assign o = f.v;
endmodule
