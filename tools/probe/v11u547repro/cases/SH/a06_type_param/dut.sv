// ownParamDropsImportCopy547: v11u547 attack SH/a06_type_param
package p;
  localparam type T = logic [3:0];
  parameter int W = 4;
endpackage
module dut import p::*; #(parameter type T = logic [7:0]) (input T d, output T q);
  assign q = d;
endmodule
