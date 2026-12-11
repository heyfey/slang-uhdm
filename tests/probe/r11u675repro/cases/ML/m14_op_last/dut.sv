module dut(input logic [63:0] a, output logic y);
  assign y = a == "abc\
defg";
endmodule
