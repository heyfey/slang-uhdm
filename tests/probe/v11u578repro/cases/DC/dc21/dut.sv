module dut(output logic [63:0] c);
  logic [63:0] c2;
  assign {c2} = {1, 2};
  assign c = c2;
endmodule
