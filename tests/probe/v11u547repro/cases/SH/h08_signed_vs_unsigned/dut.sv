// ownParamPhantomElabPa547: v11u547 attack SH/h08_signed_vs_unsigned
package p;
  parameter int unsigned N = 3;
endpackage
module dut import p::*; #(parameter int N = -2) (output logic [7:0] y);
  assign y = N;
endmodule
