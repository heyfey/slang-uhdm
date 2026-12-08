module dut #(parameter real R = 1.5) (output logic [127:0] w);
  assign w = {4'd1, 1'b0} + $rtoi(R);
endmodule
