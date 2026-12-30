module top(input real a, output logic z);
  assign z = a inside {[1.0 +%- 10.0]};
endmodule
