module dut (output logic [127:0] w);
  assign w = {65'd3 - 65'd1, 1'b0};
endmodule
