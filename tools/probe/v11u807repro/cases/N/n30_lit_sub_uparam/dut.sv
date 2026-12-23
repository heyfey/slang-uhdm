module dut #(parameter logic [7:0] P = 8'b00000010)(output logic [7:0] o);
  assign o = 8'b00000001 - P;
endmodule
