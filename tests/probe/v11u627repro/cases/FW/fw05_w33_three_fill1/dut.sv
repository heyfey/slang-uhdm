typedef struct packed { logic [31:0] lo; logic hi; } w33_s;
module dut #(parameter type PT = w33_s) (output logic y);
  PT [2:0] bus;
  assign bus = '1;
  assign y = bus[2].hi;
endmodule
