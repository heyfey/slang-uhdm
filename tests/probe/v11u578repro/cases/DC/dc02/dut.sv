module dut(output logic [32:0] c);
  localparam int P = 1;
  assign c = {P, 1'b0};
endmodule
