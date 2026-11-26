// pkgQualVsIpsColons547: v11u547 attack PQ/f10_unpacked_table
package tp;
  parameter logic [15:0] RT [4] = '{16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(output logic [3:0] o);
  assign o = tp::RT[2][8 +: 4];
endmodule
