interface I; logic v; endinterface
module dut #(parameter int N = 2) (input logic a, output logic y);
  I a1[N][2]();
  assign y = a;
endmodule
