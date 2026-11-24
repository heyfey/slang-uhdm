interface I; logic v; endinterface
module dut #(parameter int P = 2) (input logic a, output logic y);
  localparam int CH = 2;
  I a1[CH*2]();
  assign y = a;
endmodule
