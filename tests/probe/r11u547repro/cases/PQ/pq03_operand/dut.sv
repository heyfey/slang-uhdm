// § pkgQualVsIpsColons547: the select inside a concatenation, next to a plain part select
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module dut(input logic [3:0] d, output logic [11:0] o);
  assign o = {tp::RC[1][0 +: 4], tp::RC[2][7:4], d ^ tp::RC[0][3:0]};
endmodule
