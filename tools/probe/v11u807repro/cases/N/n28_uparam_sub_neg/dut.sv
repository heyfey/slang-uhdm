module dut #(parameter logic [7:0] P = 8'b00000001)(output logic [7:0] o);
  assign o = P - 8'b00000010;
endmodule
