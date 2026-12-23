module dut(output logic [7:0] o);
  localparam p = 8'sb11111111 + 8'sb00000001;
  assign o = p;
endmodule
