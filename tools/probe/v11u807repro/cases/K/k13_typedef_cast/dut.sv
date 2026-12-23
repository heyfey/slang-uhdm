module dut(output logic [7:0] o);
  typedef logic [7:0] b_t;
  assign o = b_t'(8'b11111111) + 8'b00000001;
endmodule
