module dut #(parameter P = 8'sb11111111)(output logic [7:0] o);
  assign o = P + 8'b00000001;
endmodule
