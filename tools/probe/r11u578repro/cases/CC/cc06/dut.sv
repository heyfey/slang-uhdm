module dut(output logic [63:0] c);
  localparam logic [63:0] P = {1, 2};
  assign c = P;
endmodule
