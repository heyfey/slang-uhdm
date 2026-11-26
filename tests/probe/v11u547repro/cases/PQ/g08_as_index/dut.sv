// pkgQualVsIpsColons547: v11u547 attack PQ/g08_as_index
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(input logic [3:0] d, output logic o);
  assign o = d[tp::RC[1][0 +: 2]];
endmodule
