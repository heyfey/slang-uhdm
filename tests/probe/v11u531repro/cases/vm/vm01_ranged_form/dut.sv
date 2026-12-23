interface I; logic v; endinterface
module dut (input logic a, output logic y);
  localparam int CH = 2;
  I a1[0:CH-1]();
  assign y = a;
endmodule
