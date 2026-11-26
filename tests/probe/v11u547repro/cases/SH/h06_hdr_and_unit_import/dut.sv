// ownParamPhantomElabPa547: v11u547 attack SH/h06_hdr_and_unit_import
package p;
  parameter int N = 3;
endpackage
package q;
  parameter int M = 4;
endpackage
import q::*;
module dut import p::*; #(parameter int N = 6) (output logic [7:0] y, output logic [7:0] z);
  assign y = N;
  assign z = M;
endmodule
