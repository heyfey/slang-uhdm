module dut(output logic [7:0] o);
  wire [7:0] w = 8'b11111111 + 8'b00000001;
  assign o = w;
endmodule
