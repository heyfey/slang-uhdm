module top(input real a, output logic z);
  assign z = a inside {[1.5 +/- 0.5]};
endmodule
