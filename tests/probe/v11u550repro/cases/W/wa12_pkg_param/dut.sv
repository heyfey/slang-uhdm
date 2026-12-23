// v11u550 W/wa12_pkg_param
package p;
  localparam int unsigned BS = 256;
  localparam bit [63:0] C64 = 64'(BS);
endpackage
module dut(output logic [63:0] o);
  import p::*;
  localparam bit [63:0] D = C64 + 1;
  assign o = D;
endmodule
