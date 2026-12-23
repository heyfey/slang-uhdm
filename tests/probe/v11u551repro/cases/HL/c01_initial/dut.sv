// § lhsIfaceElemHpSpan551: an interface-array element member written in initial
interface ifc;
  logic [3:0] v;
  logic [1:0][3:0] w;
  modport m (output v, w);
endinterface
module dut(output logic [3:0] o);
  ifc f[2]();
  initial begin
    f[1].v = 4'd3;
    f[0].w[1] = 4'd2;
  end
  assign o = f[1].v;
endmodule
