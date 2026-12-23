module dut (output logic [127:0] w);
  assign w = {4'sd3 >>> 1, 1'b0};
endmodule
