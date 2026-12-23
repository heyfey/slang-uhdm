module dut(output logic [7:0] o);
  localparam p = 2'b10 + 2'b01;
  assign o = p + 2'b01;
endmodule
