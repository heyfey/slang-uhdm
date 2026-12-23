module dut(output logic [7:0] o);
  localparam int L = 3;
  assign o = 8'(L) - 8'b00000101;
endmodule
