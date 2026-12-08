typedef struct packed { logic [63:0] lo; logic hi; } w_s;
module dut #(parameter type PT = w_s) (output logic y);
  PT [1:0] bus;
  assign bus = '1;
  assign y = bus[1].hi;
endmodule
