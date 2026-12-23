// ownParamNoImportFold547: v11u547 attack SH/a10_genif
package p;
  parameter int N = 0;
endpackage
module dut import p::*; #(parameter int N = 1) (input logic a, output logic y);
  if (N == 1) begin : g
    assign y = a;
  end else begin : h
    assign y = ~a;
  end
endmodule
