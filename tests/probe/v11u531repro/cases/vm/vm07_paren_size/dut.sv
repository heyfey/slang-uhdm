interface I; logic v; endinterface
module dut #(parameter int N = 2) (input logic a, output logic y);
  I a1[(N)]();
  assign y = a;
endmodule
