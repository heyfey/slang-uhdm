module dut #(parameter int A = 3, parameter int B = 5) (output logic o);
  localparam bit SAME = (A > 2) <-> (B > 2);
  assign o = SAME;
endmodule
