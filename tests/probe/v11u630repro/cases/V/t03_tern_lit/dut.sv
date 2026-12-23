module dut (output logic [127:0] w);
  assign w = {1'b1 ? 4'd3 : 4'd2, 1'b0};
endmodule
