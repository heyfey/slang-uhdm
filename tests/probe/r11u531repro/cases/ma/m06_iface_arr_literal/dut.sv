interface I; logic v; endinterface
module dut (input logic a, output logic y);
  I a6[4]();
  assign y = a;
endmodule
