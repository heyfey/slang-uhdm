module dut(output wire [7:0] o);
  assign #1 o = 8'b11111111 + 8'b00000001;
endmodule
