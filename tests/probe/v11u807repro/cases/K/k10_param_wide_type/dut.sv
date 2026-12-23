module dut #(parameter logic [15:0] P = 8'b11111111)(output logic [7:0] o);
  assign o = P + 8'b00000001;
endmodule
