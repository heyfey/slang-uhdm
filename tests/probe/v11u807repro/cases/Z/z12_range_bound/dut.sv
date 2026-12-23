module dut(output logic [7:0] o);
  logic [8'b00000011 * 8'b00000011 - 1:0] v;
  assign v = '0;
  assign o = 8'(v);
endmodule
