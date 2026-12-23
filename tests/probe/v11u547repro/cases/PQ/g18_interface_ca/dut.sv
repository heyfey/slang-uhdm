// pkgQualVsIpsColons547: v11u547 attack PQ/g18_interface_ca
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
interface ifc;
  logic [3:0] v;
  assign v = tp::RC[1][4 +: 4];
endinterface
module dut(output logic [3:0] o);
  ifc i0 ();
  assign o = i0.v;
endmodule
