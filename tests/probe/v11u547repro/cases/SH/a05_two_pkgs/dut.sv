// ownParamDropsImportCopy547: v11u547 attack SH/a05_two_pkgs
package p;
  parameter int N = 3;
  parameter int A = 1;
endpackage
package q;
  parameter int N = 7;
  parameter int B = 2;
endpackage
module dut import p::*, q::*; #(parameter int N = 5) (output logic [7:0] y, output logic [7:0] z);
  assign y = N;
  assign z = A + B;
endmodule
