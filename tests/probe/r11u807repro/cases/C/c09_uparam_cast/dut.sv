module dut(output logic [7:0] o);
  localparam int unsigned W = 8;
  localparam int unsigned P = 255;
  assign o = 8'(P) + 8'(200);
endmodule
