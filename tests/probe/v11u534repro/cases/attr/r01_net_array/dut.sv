module dut(input [1:0] a, input [7:0] d, output [7:0] q);
  (* keep *) wire [7:0] w [0:3];
  assign w[0] = d; assign w[1] = d; assign w[2] = d; assign w[3] = d;
  assign q = w[a];
endmodule
