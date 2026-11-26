// ownParamDropsImportCopy547: v11u547 attack SH/a09_interface
package p;
  parameter int N = 3;
endpackage
interface bus_if import p::*; #(parameter int N = 8);
  logic [N-1:0] data;
endinterface
module dut(output logic [7:0] y);
  bus_if #(.N(8)) b ();
  assign b.data = 8'h5a;
  assign y = b.data;
endmodule
