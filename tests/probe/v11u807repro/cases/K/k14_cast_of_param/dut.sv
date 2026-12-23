module dut #(parameter P = 255)(output logic [7:0] o);
  assign o = 8'(P) + 8'b00000001;
endmodule
