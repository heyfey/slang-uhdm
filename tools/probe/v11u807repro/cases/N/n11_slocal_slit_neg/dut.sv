module dut(output logic [7:0] o);
  localparam logic signed [7:0] P = 8'sb11111111;
  assign o = P + 8'b00000000;
endmodule
