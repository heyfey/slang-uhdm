module dut #(parameter logic [15:0] P = 16'b0000000011111111)(output logic [7:0] o);
  assign o = P + 8'b00000001;
endmodule
