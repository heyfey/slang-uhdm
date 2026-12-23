module dut(input logic [31:0] i, output logic [63:0] c);
  assign c = {i, 1};
endmodule
