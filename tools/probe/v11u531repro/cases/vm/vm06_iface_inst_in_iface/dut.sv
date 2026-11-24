interface J; logic v; endinterface
interface I #(parameter int N = 2) (); J j[N+1](); endinterface
module dut (input logic a, output logic y);
  I #(.N(3)) u ();
  assign y = a;
endmodule
