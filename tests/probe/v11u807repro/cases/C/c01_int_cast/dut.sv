module dut(output logic [31:0] o);
  assign o = int'(8'b11111111) + 32'b1;
endmodule
