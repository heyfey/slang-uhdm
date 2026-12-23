module dut(input [7:0] d, (* keep *) output logic [7:0] q [2]);
  assign q[0] = d; assign q[1] = ~d;
endmodule
