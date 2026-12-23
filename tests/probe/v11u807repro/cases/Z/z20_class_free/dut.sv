module dut(output logic [7:0] o);
  assign o = 8'b11111111 + 8'b00000001;
  logic [7:0] q;
  always_comb q = 8'b11111111 + 8'b00000001;
endmodule
