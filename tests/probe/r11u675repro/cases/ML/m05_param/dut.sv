module dut(output logic [63:0] y);
  parameter P = "abc\
defg";
  assign y = P;
endmodule
