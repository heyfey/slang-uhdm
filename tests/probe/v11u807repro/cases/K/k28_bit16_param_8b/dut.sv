module dut(output logic [7:0] o);
  parameter bit [15:0] P = 8'b11111111;
  assign o = P + 8'b00000001;
endmodule
