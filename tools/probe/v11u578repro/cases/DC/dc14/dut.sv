module dut(output logic [63:0] c);
  localparam P = {1, 2};
  assign c = P;
endmodule
