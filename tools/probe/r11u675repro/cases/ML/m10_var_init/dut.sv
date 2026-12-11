module dut(output logic [63:0] y);
  logic [63:0] v = "abc\
defg";
  assign y = v;
endmodule
