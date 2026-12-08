module dut (output logic [127:0] w);
  assign w = {(4'd3 - 4'd2) + 4'd1, 1'b0};
endmodule
