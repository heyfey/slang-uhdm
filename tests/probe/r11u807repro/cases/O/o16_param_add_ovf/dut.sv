module dut(output logic [7:0] o);
  localparam [7:0] A = 8'b11111111;
  assign o = A + 8'b00000001;
endmodule
