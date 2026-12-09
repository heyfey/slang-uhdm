module dut(output logic o);
  localparam real Q = 0.25;
  localparam int K = 1;
  assign o = K ? (Q ? 1'b1 : 1'b0) : 1'b0;
endmodule
