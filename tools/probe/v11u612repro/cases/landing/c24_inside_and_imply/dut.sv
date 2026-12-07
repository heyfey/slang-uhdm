module dut #(parameter int A = 2, parameter int B = 0) (output logic o, o2);
  localparam bit IN = A inside {1, 2, 3};
  localparam bit IN2 = (A -> B) inside {1};
  assign o = IN;
  assign o2 = IN2;
endmodule
