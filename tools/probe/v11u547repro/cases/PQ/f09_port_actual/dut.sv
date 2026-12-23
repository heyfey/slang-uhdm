// pkgQualVsIpsColons547: v11u547 attack PQ/f09_port_actual
package tp;
  parameter logic [3:0][15:0] RC = {16'h0123, 16'hfedc, 16'h1111, 16'h2222};
endpackage
module sub(input logic [3:0] a, output logic [3:0] y);
  assign y = a;
endmodule
module dut(output logic [3:0] o);
  sub u (.a(tp::RC[1][12 +: 4]), .y(o));
endmodule
