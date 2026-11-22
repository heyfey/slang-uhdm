// r11u506 B/b35: package-qualified width of a literal (control: v1.87 rule kept)
// The grid and its README: tools/probe/r11u506repro/README.md.
package p;
  parameter int W = 3;
endpackage
module dut (output logic [7:0] o);
  assign o = p::W'(-1);
endmodule
