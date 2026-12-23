module dut(output logic [15:0] o);
  localparam [15:0] Q = 8'b11111110 + 8'b00000001;
  assign o = Q;
endmodule
