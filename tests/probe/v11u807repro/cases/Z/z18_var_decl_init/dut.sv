module dut(output logic [7:0] o);
  logic [7:0] v = 8'b11111111 + 8'b00000001;
  assign o = v;
endmodule
