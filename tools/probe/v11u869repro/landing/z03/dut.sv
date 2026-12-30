module top(input int a, output logic y, output logic z);
  parameter int C = 10;
  assign y = a inside {[C +/- 2], 40};
  always_comb z = a inside {[20 +%- 25]};
endmodule
