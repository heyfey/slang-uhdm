module dut(output logic [7:0] o);
  localparam [7:0] A = 8'hff;
  assign o = A + 8'b00000001;
endmodule
