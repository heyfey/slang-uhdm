module dut(output logic [3:0] a, output logic [3:0] b);
  assign {a, b} = 8'b11111111 + 8'b00000001;
endmodule
