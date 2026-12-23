interface I; logic v; endinterface
module dut #(parameter int P = 2) (input logic a, output logic y);
  I a4[2*P]();
  assign y = a;
endmodule
module top (input logic a, output logic y);
  dut #(.P(3)) u (.a, .y);
endmodule
