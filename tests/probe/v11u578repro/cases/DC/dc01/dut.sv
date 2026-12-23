module dut(output logic [64:0] c);
  localparam P = 1;
  assign c = {P, 1'b0};
endmodule
