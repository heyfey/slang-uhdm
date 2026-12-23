module dut(output logic [7:0] o);
  localparam p = 2'b11 + 2'b01;
  assign o = p + 2'b00;
endmodule
