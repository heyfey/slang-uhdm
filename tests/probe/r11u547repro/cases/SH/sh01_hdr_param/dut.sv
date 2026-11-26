// § ownParamDropsImportCopy547: a header parameter shadows the header import
package p;
  parameter int N = 3;
  parameter int M = 4;
endpackage
module dut import p::*; #(parameter int N = 8) (output logic [7:0] y, output logic [7:0] z);
  assign y = N;
  assign z = M;
endmodule
