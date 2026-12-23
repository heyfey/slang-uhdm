typedef struct packed { logic b; } one_s;
module dut #(parameter type PT = one_s) (output logic y);
  PT [2:0] bus;
  assign bus = '1;
  assign y = bus[1].b;
endmodule
