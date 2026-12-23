module c(output logic [7:0] o);
  assign o = 8'b11111111 + 8'b00000001;
endmodule
module dut(output logic [7:0] o);
  assign o = 8'b0;
endmodule
