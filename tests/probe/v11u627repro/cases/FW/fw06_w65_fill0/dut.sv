typedef struct packed { logic [63:0] lo; logic hi; } w65_s;
module dut #(parameter type PT = w65_s) (output logic y);
  PT [1:0] bus;
  assign bus = '0;
  assign y = bus[0].hi;
endmodule
