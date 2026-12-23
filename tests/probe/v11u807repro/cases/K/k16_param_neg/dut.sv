module dut #(parameter P = -1)(output logic [7:0] o);
  assign o = P + 8'b00000001;
endmodule
