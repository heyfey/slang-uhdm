// § pkgQualVsIpsColons547: a qualified table, element select then an indexed part select
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(output logic [3:0] o);
  assign o = tp::RC[3][8 +: 4];
endmodule
