package p; parameter int N = 3; endpackage
interface I; logic v; endinterface
module dut (input logic a, output logic y);
  I a1[p::N]();
  assign y = a;
endmodule
