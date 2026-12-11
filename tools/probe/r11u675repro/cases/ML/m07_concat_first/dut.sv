module dut(output logic [71:0] y);
  assign y = {"abc\
defg", 8'h0};
endmodule
