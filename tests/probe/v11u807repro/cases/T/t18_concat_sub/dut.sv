module dut(output logic [7:0] o);
  assign o = {4'b0000, 4'b0001} - 8'b00000010;
endmodule
