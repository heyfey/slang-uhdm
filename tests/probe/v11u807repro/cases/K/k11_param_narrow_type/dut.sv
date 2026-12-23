module dut #(parameter logic [3:0] P = 8'b00001111)(output logic [7:0] o);
  assign o = P + 4'b0001;
endmodule
