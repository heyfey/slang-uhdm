module dut(output logic [0:0] o);
  assign o = (8'b1 == 8'b0) + 1'b1;
endmodule
