// ownParamDropsImportCopy547: v11u547 attack SH/a01_explicit_plus_wild
package p;
  parameter int N = 3;
  parameter int K = 5;
endpackage
module dut(output logic [7:0] y, output logic [7:0] z);
  import p::K;
  import p::*;
  parameter int N = 9;
  assign y = N;
  assign z = K;
endmodule
