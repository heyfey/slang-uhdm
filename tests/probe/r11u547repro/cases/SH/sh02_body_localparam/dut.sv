// § ownParamDropsImportCopy547: a body localparam shadows the header import
package p;
  parameter int N = 3;
  parameter int M = 4;
endpackage
module dut import p::*; (output logic [7:0] y, output logic [7:0] z);
  localparam int N = 9;
  assign y = N;
  assign z = M;
endmodule
