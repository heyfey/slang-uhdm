typedef struct packed { logic [31:0] lo; logic [31:0] hi; } w64_s;
module dut #(parameter type PT = w64_s) (output logic y);
  PT [1:0] bus;
  assign bus = '0;
  assign y = bus[0].hi[3];
endmodule
