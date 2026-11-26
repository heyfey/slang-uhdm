// § ownParamDropsImportCopy547: a $unit import, a module parameter of the same name
package p;
  parameter int N = 3;
  parameter int M = 4;
endpackage
import p::*;
module dut #(parameter int N = 5) (output logic [7:0] y, output logic [7:0] z);
  assign y = N;
  assign z = M;
endmodule
