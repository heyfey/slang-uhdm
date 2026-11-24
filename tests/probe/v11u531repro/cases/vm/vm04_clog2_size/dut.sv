interface I; logic v; endinterface
module dut #(parameter int N = 8) (input logic a, output logic y);
  I a1[$clog2(N)]();
  assign y = a;
endmodule
