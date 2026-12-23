module dut #(parameter logic [7:0] P = 8'b00010000)(output logic [7:0] o);
  assign o = P * 8'b00010000;
endmodule
