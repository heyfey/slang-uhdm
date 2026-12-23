// § pkgQualVsIpsColons547: a constant concatenation (the elaborated assign is re-built)
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(output logic [7:0] o);
  assign o = {tp::RC[1][0 +: 4], tp::RC[2][3:0]};
endmodule
