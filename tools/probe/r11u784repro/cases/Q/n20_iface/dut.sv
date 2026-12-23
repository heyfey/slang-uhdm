// pass 784 grid Q: n05 in an interface instantiated by the module
interface ifc;
  logic [3:0] a [5];
  wire [7:0] w = $high(a);
endinterface
module dut (output logic [7:0] o);
  ifc u ();
  assign o = u.w;
endmodule
